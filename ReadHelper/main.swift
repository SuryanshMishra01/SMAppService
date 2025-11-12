//
//  main.swift
//  LoginItemHelper
//
//  Created by Suryansh Mishra on 11/11/25.
//

import Foundation
    
let serviceName = "com.wg.helper"
let listener = NSXPCListener(machServiceName: serviceName)

class Delegate: NSObject, NSXPCListenerDelegate {
    let exportedObject = HelperService()
    func listener(_ listener: NSXPCListener, shouldAcceptNewConnection newConnection: NSXPCConnection) -> Bool {
        newConnection.exportedInterface = NSXPCInterface(with: WGHelperServiceProtocol.self)
        newConnection.exportedObject = exportedObject
        newConnection.resume()
        return true
    }
}

let delegate = Delegate()
listener.delegate = delegate
print("Privileged helper starting: \(serviceName)")
listener.resume()

dispatchMain() // keep running
