//
//  HelperClient.swift
//  SMAppService
//
//  Created by Suryansh Mishra on 12/11/25.
//

import Foundation

class HelperClient {
    private var connection: NSXPCConnection?

    init() {
        self.connection = NSXPCConnection(machServiceName: "com.wg.helper", options: .privileged)  // or nil options
        self.connection?.remoteObjectInterface = NSXPCInterface(with: WGHelperServiceProtocol.self)
        self.connection?.resume()
    }

    func readFile(atPath path: String, completion: @escaping (Data?, String?) -> Void) {
        guard let proxy = connection?.remoteObjectProxy as? WGHelperServiceProtocol else {
            completion(nil, "Failed to get proxy")
            return
        }
        proxy.readFileInCaps(atPath: path) { data, error in
            completion(data, error)
        }
    }

    deinit {
        connection?.invalidate()
    }
}
