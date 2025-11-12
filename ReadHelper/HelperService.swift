//
//  HelperProtocol.swift
//  SMAppService
//
//  Created by Suryansh Mishra on 11/11/25.
//

import SwiftUI



// Exported object
class HelperService: NSObject, WGHelperServiceProtocol {
    func readFileInCaps(atPath path: String, withReply reply: @escaping (Data?, String?) -> Void) {
        let fileURL = URL(fileURLWithPath: path)
        do {
            let data = try Data(contentsOf: fileURL)
            reply(data, nil)
        } catch {
            reply(nil, "Failed to read: \(error.localizedDescription)")
        }
    }
   
}
