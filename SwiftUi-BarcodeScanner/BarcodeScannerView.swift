import SwiftUI

struct BarcodeScannerView: View {

    @State private var scannedBarcode: String = ""
    @State private var showCopiedToast = false

    var body: some View {
        NavigationStack {
            ZStack {
                
                // Soft background
                LinearGradient(
                    colors: [.black.opacity(0.9), .gray.opacity(0.8)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 30) {

                    // Camera Card
                    ScannerView(ScannedCode: $scannedBarcode)
//                    Rectangle()
                        .frame(height: 450)
                    
                    VStack(spacing: 12) {
                        Label("Scanned Barcode", systemImage: "barcode.viewfinder")
                            .font(.headline)
                            .foregroundStyle(.white.opacity(0.8))

                        Text(scannedBarcode.isEmpty ? "Not yet scanned" : scannedBarcode)
                            .font(.title2)
                            .bold()
                            .multilineTextAlignment(.center)
                            .foregroundStyle(scannedBarcode.isEmpty ? .red : .green)
                            .padding(.horizontal)
                    }
                    .padding()
                    .background(.ultraThinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.horizontal)

                    if !scannedBarcode.isEmpty {
                        Button {
                            UIPasteboard.general.string = scannedBarcode
                            withAnimation {
                                showCopiedToast = true
                            }

                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                                withAnimation {
                                    showCopiedToast = false
                                }
                            }

                        } label: {
                            HStack {
                                Image(systemName: "doc.on.doc.fill")
                                Text("Copy Code")
                            }
                            .font(.headline)
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(
                                LinearGradient(
                                    colors: [.green, .mint],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 14))
                        }
                        .padding(.horizontal)
                    }

                    Spacer()
                }
                .padding(.top)

                // Toast
                if showCopiedToast {
                    VStack {
                        Spacer()
                        Text("Copied to Clipboard")
                            .padding()
                            .background(.black.opacity(0.8))
                            .foregroundStyle(.white)
                            .clipShape(Capsule())
                            .padding(.bottom, 40)
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
            .navigationTitle("Barcode Scanner")
            .navigationSubtitle("by Aman Verma")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}
//
//#Preview {
//    BarcodeScannerView()
//}
