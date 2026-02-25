import SwiftUI

struct ScannerView: UIViewControllerRepresentable {
    
    @Binding var ScannedCode: String

    func makeCoordinator() -> Coordinator {
        Coordinator(scannerView: self)
    }

    func makeUIViewController(context: Context) -> ScannerVC {
        ScannerVC(scannerDelegate: context.coordinator)
    }

    func updateUIViewController(_ uiViewController: ScannerVC, context: Context) {
       
    }

    final class Coordinator: NSObject, ScannerVCDelegate {
        private let scannerView: ScannerView
        init(scannerView:ScannerView){
            self.scannerView = scannerView
        }
        func didScan(barcode: String) {
           scannerView.ScannedCode = barcode
        }

        func didSurface(error: CameraError) {
            print("Scanner error:", error)
        }
    }
}
#Preview {
    ScannerView(ScannedCode: .constant("123456"))
}
 
