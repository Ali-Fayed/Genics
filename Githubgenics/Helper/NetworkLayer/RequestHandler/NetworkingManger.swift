//
//  NetworkingManger.swift
//  Githubgenics
//
//  Created by Ali Fayed on 18/01/2021.
//  Copyright © 2021 Githubgenics. All rights reserved.
//

import Alamofire
import UIKit

class NetworkingManger {
    static let shared = NetworkingManger()
    private let decodingQueue = DispatchQueue(label: "comm.product.Genics.network.decoding", qos: .userInitiated)
    let afSession: Session = {
        let networkLogger = NetworkLogger()
        let interceptor = RequestIntercptor()
        return Session(
            interceptor: interceptor,
            eventMonitors: [networkLogger])
    }()

    func performRequest<T: Decodable>(
        dataModel: T.Type,
        requestData: URLRequestConvertible,
        pagination isPaginating: Bool = false,
        completion: @escaping (Result<T, Error>) -> Void
    ) {
        self.afSession.request(requestData)
            .validate(statusCode: 200...300)
            .responseDecodable(of: T.self, queue: decodingQueue) { response in
                DispatchQueue.main.async {
                    switch response.result {
                    case .success(let value):
                        completion(.success(value))
                    case .failure(let error):
                        completion(.failure(error))
                    }
                }
            }
    }
}
