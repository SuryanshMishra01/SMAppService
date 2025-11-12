//
//  ContentView.swift
//  SMAppService
//
//  Created by Suryansh Mishra on 11/11/25.
//



import SwiftUI
import ServiceManagement

struct ContentView: View {
    @Binding var helperStatus: SMAppService.Status
    @State private var path: String = ""
    @State private var output: String = ""

    var body: some View {
        VStack(spacing: 20) {
            TextField("Enter file path", text: $path)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            Button("Read File in Caps") {
                let client = HelperClient()
                client.readFile(atPath: path) { data, error in
                    if let error = error {
                        DispatchQueue.main.async {
                            output = "Error: \(error)"
                        }
                    } else if let data = data {
                        let str = String(decoding: data, as: UTF8.self).uppercased()
                        DispatchQueue.main.async {
                            output = str
                        }
                    } else {
                        DispatchQueue.main.async {
                            output = "No data received"
                        }
                    }
                }
            }
            .buttonStyle(.borderedProminent)

            Text("Helper Status: \(String(describing: helperStatus))")
                .font(.footnote)
                .foregroundColor(.gray)

            ScrollView {
                Text(output)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }
        }
        .padding()
    }
}
