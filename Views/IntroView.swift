import SwiftUI

struct IntroView: View {
    var onStart: () -> Void
    @State private var showingCredits = false
    @State private var showingDisclaimer = false
    var body: some View {
        ZStack {

            Color.appNavy.ignoresSafeArea()
            VStack {
                Spacer()

                VStack(spacing: 12) {
                    Text("Airway")
                        .font(.largeTitle).fontWeight(.heavy)
                        .foregroundColor(.white)
                    Text("Pediatric First Aid Simulator")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.7))
                }
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(.isHeader)
                .accessibilityLabel("Airway, Pediatric First Aid Simulator")
                Spacer()

                VStack(spacing: 16) {

                    Button(action: onStart) {
                        Text("Start Simulation")
                            .font(.title3).fontWeight(.bold)
                            .foregroundColor(.appNavy)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 18)
                            .background(Color.white)
                            .cornerRadius(16)
                    }
                    .accessibilityLabel("Start Simulation")
                    .accessibilityHint("Proceeds to the first scenario")

                    Button(action: { showingDisclaimer = true }) {
                        Text("Medical Disclaimer")
                            .font(.callout).fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.appRed)
                            .cornerRadius(16)
                    }
                    .accessibilityLabel("Medical Disclaimer")
                    .accessibilityHint("Opens a popup with important medical information")

                    Button(action: { showingCredits = true }) {
                        Text("Credits & Assets")
                            .font(.callout).fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .overlay(
                                RoundedRectangle(cornerRadius: 16)
                                    .stroke(Color.white.opacity(0.3), lineWidth: 2)
                            )
                    }
                    .accessibilityLabel("Credits and Assets")
                    .accessibilityHint("Opens a popup displaying the creators of the assets used in the application")
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 60)
            }
        }

        .sheet(isPresented: $showingDisclaimer) {
            DisclaimerModal()
        }
        .sheet(isPresented: $showingCredits) {
            CreditsModal()
        }
    }
}

struct DisclaimerModal: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("This application is an educational prototype submitted for the WWDC Swift Student Challenge 2026. It is not a certified medical tool.")
                        .font(.body)
                        .accessibilityLabel("This application is an educational prototype submitted for the WWDC Swift Student Challenge 2026. It is not a certified medical tool.")
                    Text("In a real emergency case involving a choking infant, immediately call emergency services (911 / 112) before or while doing first aid protocols.")
                        .font(.body)
                        .fontWeight(.bold)
                        .accessibilityLabel("In a real emergency case involving a choking infant, immediately call emergency services (911 or 112) before or while doing first aid protocols.")
                }
                .padding()
            }
            .navigationTitle("Medical Disclaimer")
            .navigationBarItems(trailing: Button("Close") { dismiss() })
        }
    }
}

struct CreditsModal: View {
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Audio")
                            .font(.headline)
                            .fontWeight(.bold)
                            .accessibilityAddTraits(.isHeader)
                        Text("Baby Crying Sound Effect by DRAGON-STUDIO via Pixabay ")
                            .font(.body)
                        Text("Heartbeat Sound Effect by BRVHRTZ via Pixabay ")
                            .font(.body)
                        Text("Baby Laughing Sound Effect by Scratchonix via Pixabay ")
                            .font(.body)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Development")
                            .font(.headline)
                            .fontWeight(.bold)
                            .accessibilityAddTraits(.isHeader)
                        Text("Code architecture, debugging, and CoreMotion logic assisted by Gemini AI")
                            .font(.body)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Visual Assets")
                            .font(.headline)
                            .fontWeight(.bold)
                            .accessibilityAddTraits(.isHeader)
                        Text("Initial image concepts are assisted by Gemini AI")
                            .font(.body)
                        Text("Illustrations created by Dicky Dharma Susanto")
                            .font(.body)
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Medical Reference")
                            .font(.headline)
                            .fontWeight(.bold)
                            .accessibilityAddTraits(.isHeader)
                        Text("Pediatric Protocols referenced from British Red Cross and St John Ambulance")
                            .font(.body)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding()
            }
            .navigationTitle("Credits")
            .navigationBarItems(trailing: Button("Close") { dismiss() })
        }
    }
}
