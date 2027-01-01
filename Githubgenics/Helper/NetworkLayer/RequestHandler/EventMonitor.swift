//
//  EventMonitor.swift
//  Githubgenics
//
//  Created by Ali Fayed on 31/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Alamofire
import UIKit

final class NetworkLogger: EventMonitor {
  let queue = DispatchQueue(label: "com.product.IOS14.Githubgenics.networklogger")

  func requestDidFinish(_ request: Request) {
    let method = request.request?.httpMethod ?? "UNKNOWN"
    let host = request.request?.url?.host ?? "unknown-host"
    let path = request.request?.url?.path ?? ""
    AppLogger.network.debug("Request finished: \(method, privacy: .public) \(host, privacy: .public)\(path, privacy: .public)")
  }

  func request<Value>(_ request: DataRequest, didParseResponse response: DataResponse<Value, AFError>) {
    let statusCode = response.response?.statusCode ?? -1
    let path = request.request?.url?.path ?? ""
    AppLogger.network.debug("Response parsed: status \(statusCode, privacy: .public) for \(path, privacy: .public)")
  }
}
