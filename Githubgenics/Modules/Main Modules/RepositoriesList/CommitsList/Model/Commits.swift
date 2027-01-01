//
//  Commits.swift
//  Githubgenics
//
//  Created by Ali Fayed on 02/02/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

struct Commit {
  let authorName: String
  let message: String
    let commitURL: String
    let authorAvatarURL: String

  enum CodingKeys: String, CodingKey {
    case authorName = "name"
    case message
    case commit
    case author
    case avatarURL = "avatar_url"
    case htmlURL = "html_url"
  }
}

extension Commit: Decodable {
  init(from decoder: Decoder) throws {
    let container = try decoder.container(keyedBy: CodingKeys.self)
    let commit = try container.nestedContainer(keyedBy: CodingKeys.self, forKey: .commit)
    if let authorContainer = try? container.nestedContainer(keyedBy: CodingKeys.self, forKey: .author) {
      authorAvatarURL = try authorContainer.decodeIfPresent(String.self, forKey: .avatarURL) ?? ""
    } else {
      authorAvatarURL = ""
    }
    message = try commit.decode(String.self, forKey: .message)
    let author = try commit.nestedContainer(keyedBy: CodingKeys.self, forKey: .author)
    authorName = try author.decode(String.self, forKey: .authorName)
    commitURL = try container.decode(String.self, forKey: .htmlURL)
  }
}
