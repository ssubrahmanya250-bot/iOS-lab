
import SwiftUI

struct ContentView: View {
    
    @State private var animalDetected = true
    @State private var animalName = "Elephant"
    @State private var confidence = "96%"
    @State private var detectionTime = "04:35 PM"
    
    var body: some View {
        
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    
                    Text("WildGuard")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 250)
                        
                        Image(systemName: "camera.viewfinder")
                            .font(.system(size: 80))
                            .foregroundColor(.gray)
                        
                        Text("Live Camera Feed")
                            .padding(.top, 180)
                    }
                    .padding(.horizontal)
                    
                    if animalDetected {
                        
                        VStack(spacing: 10) {
                            
                            HStack {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.red)
                                
                                Text("Animal Detected")
                                    .font(.title2)
                                    .bold()
                            }
                            
                            Text(animalName)
                                .font(.system(size: 40, weight: .bold))
                            
                            Text("Confidence: \(confidence)")
                            
                            Text("Detected at: \(detectionTime)")
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.15))
                        .cornerRadius(15)
                        .padding(.horizontal)
                    }
                    
                    VStack(spacing: 15) {
                        
                        Button(action: {}) {
                            Label("Sound Alarm", systemImage: "speaker.wave.3.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.red)
                        
                        Button(action: {}) {
                            Label("Flash Lights", systemImage: "flashlight.on.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
                        
                        Button(action: {}) {
                            Label("Notify Security", systemImage: "bell.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.blue)
                    }
                    .padding(.horizontal)
                    
                    VStack(alignment: .leading) {
                        
                        Text("Recent Detections")
                            .font(.headline)
                        
                        DetectionRow(
                            animal: "Elephant",
                            time: "04:35 PM",
                            color: .red
                        )
                        
                        DetectionRow(
                            animal: "Deer",
                            time: "09:15 AM",
                            color: .green
                        )
                        
                        DetectionRow(
                            animal: "Wild Boar",
                            time: "07:02 AM",
                            color: .orange
                        )
                    }
                    .padding()
                }
            }
            .navigationBarHidden(true)
        }
    }
}

struct DetectionRow: View {
    
    let animal: String
    let time: String
    let color: Color
    
    var body: some View {
        HStack {
            Circle()
                .fill(color)
                .frame(width: 12, height: 12)
            
            Text(animal)
            
            Spacer()
            
            Text(time)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 5)
    }
}

#Preview {
    ContentView()
}
