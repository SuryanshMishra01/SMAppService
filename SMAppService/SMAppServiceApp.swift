//
//  SMAppServiceApp.swift
//  SMAppService
//
//  Created by Suryansh Mishra on 11/11/25.
//



import SwiftUI
import ServiceManagement

@main
struct MyApp: App {
    @State private var helperStatus: SMAppService.Status = .notRegistered

    var body: some Scene {
        WindowGroup {
            ContentView(helperStatus: $helperStatus)
                .onAppear {
                    registerHelper()
                }
        }
    }

    func registerHelper() {
        let plistName = "com.wg.helper.plist"   // make sure this file is in app bundle
        let service = SMAppService.agent(plistName: plistName)

        do {
            try service.register()
            helperStatus = service.status
            print("Helper registered successfully")
        } catch {
            print("Failed to register helper: \(error)")
            helperStatus = service.status
        }
    }
}

