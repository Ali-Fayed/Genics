//
//  PerformanceTests.swift
//  Githubgenics
//
//  Created by Ali Fayed on 01/01/2027.
//  Copyright © 2027 Githubgenics. All rights reserved.
//

import Foundation
import Testing
import UIKit
import XCTest
@testable import Githubgenics

final class PerformanceBenchmarkTests: XCTestCase {

    @MainActor
    func testExploreCellReusePerformanceAndSubviewCount() {
        let cell = ExploreCollectionViewCell(frame: CGRect(x: 0, y: 0, width: 420, height: 450))
        let header = UIImageView(frame: CGRect(x: 0, y: 0, width: 420, height: 180))
        let owner = UIImageView(frame: CGRect(x: 0, y: 0, width: 50, height: 50))
        cell.repoHeader = header
        cell.repoOwnerImage = owner
        cell.contentView.addSubview(header)
        cell.contentView.addSubview(owner)

        let json = Data("""
        {
          "name": "Githubgenics",
          "full_name": "Ali-Fayed/Githubgenics",
          "description": "Fast iOS GitHub client",
          "stargazers_count": 120,
          "language": "Swift",
          "html_url": "https://github.com/Ali-Fayed/Githubgenics",
          "owner": {
            "login": "Ali-Fayed",
            "avatar_url": ""
          }
        }
        """.utf8)
        guard let repo = try? JSONDecoder().decode(Repository.self, from: json) else {
            XCTFail("Failed to decode sample repo")
            return
        }

        let start = CFAbsoluteTimeGetCurrent()
        for _ in 0..<50 {
            cell.prepareForReuse()
            cell.cellData(with: repo)
        }
        let elapsedMs = (CFAbsoluteTimeGetCurrent() - start) * 1000.0
        let blurCount = cell.contentView.subviews.filter { $0 is UIVisualEffectView }.count
        NSLog("PERF_MEASURE explore_reuse_50_ms=%.3f blur_subviews=%d", elapsedMs, blurCount)
        XCTAssertEqual(blurCount, 1)
    }

    func testLargeJSONDecodingPerformance() {
        let item = """
        {"name":"Repo","full_name":"octocat/Repo","description":"Sample","stargazers_count":42,"language":"Swift",\
        "html_url":"https://github.com/octocat/Repo",\
        "owner":{"login":"octocat","avatar_url":"https://avatars.githubusercontent.com/u/1?v=4"}}
        """
        let payload = Data(("{\"items\":[" + Array(repeating: item, count: 200).joined(separator: ",") + "]}").utf8)

        measure {
            _ = try? JSONDecoder().decode(Repositories.self, from: payload)
        }
    }
}

struct MemoryAndLifecycleTests {

    @Test("View controllers deallocate cleanly after being released")
    @MainActor
    func viewControllersDeallocate() {
        weak var weakWebVC: GithubViewController?
        weak var weakHomeVM: HomeViewModel?
        weak var weakReposVM: ReposViewModel?
        weak var weakUsersVM: UsersViewModel?
        weak var weakBookmarksVM: BookmarksViewModel?
        weak var weakCommitsVM: CommitsViewModel?
        weak var weakIssuesVM: IssuesViewModel?

        autoreleasepool {
            let webVC = GithubViewController()
            webVC.loadViewIfNeeded()
            weakWebVC = webVC

            let homeVM = HomeViewModel()
            homeVM.initHomeTableCellData()
            weakHomeVM = homeVM

            let reposVM = ReposViewModel()
            weakReposVM = reposVM

            let usersVM = UsersViewModel()
            weakUsersVM = usersVM

            let bookmarksVM = BookmarksViewModel()
            weakBookmarksVM = bookmarksVM

            let commitsVM = CommitsViewModel()
            weakCommitsVM = commitsVM

            let issuesVM = IssuesViewModel()
            weakIssuesVM = issuesVM
        }

        #expect(weakWebVC == nil)
        #expect(weakHomeVM == nil)
        #expect(weakReposVM == nil)
        #expect(weakUsersVM == nil)
        #expect(weakBookmarksVM == nil)
        #expect(weakCommitsVM == nil)
        #expect(weakIssuesVM == nil)
    }
}
