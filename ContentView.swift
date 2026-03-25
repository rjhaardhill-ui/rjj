import SwiftUI

struct ContentView: View {
    @State private var scriptText = "-- Paste your Roblox Lua script here\nprint(\"Xeno iOS Loaded by XANDER!\")\ngame.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 100"
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 25) {
                Text("My Xeno iOS")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.red)
                
                TextEditor(text: \)
                    .frame(height: 380)
                    .background(Color.gray.opacity(0.25))
                    .cornerRadius(12)
                    .foregroundColor(.white)
                    .font(.system(size: 16))
                
                Button(action: {
                    executeLua(scriptText)
                }) {
                    Text("EXECUTE")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.horizontal, 40)
                        .padding(.vertical, 15)
                }
                .background(Color.red)
                .foregroundColor(.white)
                .cornerRadius(12)
            }
            .padding()
        }
    }
    
    func executeLua(_ code: String) {
        print("Sending to C++ core: \\(code)")
        // TODO: Add real Swift-C++ interop here
    }
}

@main
struct MyXenoIOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
