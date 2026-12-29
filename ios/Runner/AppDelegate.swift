import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
    private var paymentChannel: FlutterMethodChannel?
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        return super.application(application, didFinishLaunchingWithOptions: launchOptions)
    }
    
    func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
        
        guard let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "PaymentChannel") else {
            return
        }
        
        let channel = FlutterMethodChannel(
            name: "hangrut/payment",
            binaryMessenger: registrar.messenger()
        )
        paymentChannel = channel
        
        channel.setMethodCallHandler { call, result in
            switch call.method {
            case "order":
                guard let args = call.arguments as? [String: Any],
                      let orderId = args["orderId"] as? String,
                      let product = args["product"] as? String,
                      let price = args["price"] as? Int else {
                    result(FlutterError(code: "Error", message: "orderId, product, price null", details: nil))
                    return
                }
                
                guard let controller = registrar.viewController else {
                    result(FlutterError(code: "Error", message: "viewController null", details: nil))
                    return
                }
                
                print("IOS 요청: \(orderId)")
                
                let paymentVC = PaymentViewController(orderId: orderId, product: product, price: price) { payload in
                    result(payload)
                }
                
                paymentVC.modalPresentationStyle = .fullScreen
                controller.present(paymentVC, animated: true)
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }
}
