//
//  WGHelperServiceProtocol.swift
//  SMAppService
//
//  Created by Suryansh Mishra on 12/11/25.
//

import Foundation

@objc protocol WGHelperServiceProtocol {
    func readFileInCaps(atPath path: String, withReply reply: @escaping (Data?, String?) -> Void)
}
