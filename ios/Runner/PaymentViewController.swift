//
//  PaymentViewController.swift
//  Runner
//
//  Created by jonghoKim on 12/29/26.
//

import UIKit
import TossPayments

final class PaymentViewController: UIViewController, TossPaymentsDelegate {
    private let orderId: String
    private let product: String
    private let price: Int
    private let onFinish: ([String: String]) -> Void
    
    private let widget: PaymentWidget
    private var finished = false
    
    private let scrollView = UIScrollView()
    private let stackView = UIStackView()
    private let payButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    
    init(orderId: String, product: String, price: Int, onFinish: @escaping ([String : String]) -> Void) {
        self.orderId = orderId
        self.product = product
        self.price = price
        self.onFinish = onFinish
        self.widget = PaymentWidget(clientKey: "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm", customerKey: orderId)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init not implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        overrideUserInterfaceStyle = .light
        view.backgroundColor = .white
        scrollView.backgroundColor = .white
        stackView.backgroundColor = .white
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.axis = .vertical
        stackView.spacing = 12
        
        payButton.setTitle("결제", for: .normal)
        cancelButton.setTitle("취소", for: .normal)
        payButton.addTarget(self, action: #selector(payTapped), for: .touchUpInside)
        cancelButton.addTarget(self, action: #selector(cancelTapped), for: .touchUpInside)
        
        let productLabel = UILabel()
        productLabel.text = product
        productLabel.font = .systemFont(ofSize: 20)
        productLabel.numberOfLines = 0

        let priceLabel = UILabel()
        priceLabel.text = "\(price)원"
        priceLabel.font = .boldSystemFont(ofSize: 20)
        priceLabel.setContentHuggingPriority(.required, for: .horizontal)

        let infoRow = UIStackView(arrangedSubviews: [productLabel, priceLabel])
        infoRow.axis = .horizontal
        infoRow.alignment = .center
        infoRow.spacing = 8
        
        let buttonRow = UIStackView(arrangedSubviews: [cancelButton, payButton])
        buttonRow.axis = .horizontal
        buttonRow.distribution = .fillEqually
        buttonRow.spacing = 12
        buttonRow.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(scrollView)
        view.addSubview(buttonRow)
        scrollView.addSubview(stackView)
        
        let paymentMethod = widget.renderPaymentMethods(
            amount: PaymentMethodWidget.Amount(value: Double(price))
        )
        
        let agreement = widget.renderAgreement()
        stackView.addArrangedSubview(infoRow)
        stackView.addArrangedSubview(paymentMethod)
        stackView.addArrangedSubview(agreement)
        
        widget.delegate = self
        
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            scrollView.bottomAnchor.constraint(equalTo: buttonRow.topAnchor, constant: -12),
            
            stackView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            stackView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            stackView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            buttonRow.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            buttonRow.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            buttonRow.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            buttonRow.heightAnchor.constraint(equalToConstant: 48)
        ])
    }
    
    @objc private func payTapped() {
        widget.requestPayment(
            info: DefaultWidgetPaymentInfo(
                orderId: orderId,
                orderName: product
            )
        )
    }
    
    @objc private func cancelTapped() {
        finish(["status": "cancel"])
    }
    
    func handleSuccessResult(_ success: TossPaymentsResult.Success) {
        finish(["status": "success"])
    }
    
    func handleFailResult(_ fail: TossPaymentsResult.Fail) {
        if fail.errorCode == "PAY_PROCESS_CANCELED" {
            finish(["status": "cancel"])
        } else {
            finish(["status": "fail", "message": fail.errorMessage])
        }
    }
    
    private func finish(_ payload: [String: String]) {
        guard !finished else { return }
        finished = true
        dismiss(animated: true) {
            self.onFinish(payload)
        }
    }
}
