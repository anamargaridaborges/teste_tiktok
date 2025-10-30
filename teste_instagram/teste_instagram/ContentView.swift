//
//  ContentView.swift
//  teste_instagram
//
//  Created by Ana Margarida Diniz Silva Borges on 28/10/25.
//

import SwiftUI
import SwiftData
import TikTokOpenSDKCore
import TikTokOpenAuthSDK

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State var codigo = ""
    
    func requisicao () {
        let authRequest = TikTokAuthRequest(scopes: ["user.info.basic"],
                                            redirectURI: "https://gardinidev.com")
        
        /* Step 2 */
        authRequest.send { response in
            /* Step 3 */
            print(response)
            guard let authResponse = response as? TikTokAuthResponse else { print("Uai"); return }
            if authResponse.errorCode == .noError {
                codigo = authResponse.authCode!
                print("Auth code: \(authResponse.authCode ?? "")")
            } else {
                print("Authorization Failed!")
                print("Error: \(authResponse.error ?? "")")
                      print("Error Description:\(authResponse.errorDescription ?? "")")
            }
        }
    }

    var body: some View {
        VStack {
            Text("\(codigo)")
            Button (action: {requisicao()}) {
                Text("Oi")
            }
        }
    }

    private func addItem() {
        withAnimation {
            let newItem = Item(timestamp: Date())
            modelContext.insert(newItem)
        }
    }

    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            for index in offsets {
                modelContext.delete(items[index])
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
