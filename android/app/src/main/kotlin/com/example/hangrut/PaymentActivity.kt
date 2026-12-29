package com.example.hangrut

import android.content.Intent
import android.util.Log
import androidx.activity.viewModels
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.lifecycleScope
import androidx.lifecycle.repeatOnLifecycle
import com.example.hangrut.databinding.ActivityPaymentBinding
import com.tosspayments.paymentsdk.PaymentWidget
import com.tosspayments.paymentsdk.model.PaymentCallback
import com.tosspayments.paymentsdk.model.PaymentWidgetStatusListener
import com.tosspayments.paymentsdk.model.TossPaymentResult
import com.tosspayments.paymentsdk.view.PaymentMethod
import kotlinx.coroutines.launch
import java.util.UUID

class PaymentActivity : BaseActivity<ActivityPaymentBinding>() {
    private val paymentViewModel: PaymentViewModel by viewModels()

    lateinit var paymentWidget: PaymentWidget

    override fun getViewBinding(): ActivityPaymentBinding {
        return ActivityPaymentBinding.inflate(layoutInflater)
    }

    override fun initView() {
        super.initView()

        paymentViewModel.apply {
            initPayment(orderId = intent.getStringExtra(PaymentExtra.ORDER_ID.key).orEmpty())
            registerOrderInfo(
                product = intent.getStringExtra(PaymentExtra.PRODUCT.key).orEmpty(),
                price = intent.getIntExtra(PaymentExtra.PRICE.key, 0)
            )
        }

        paymentViewModel.orderId.value?.let {
            paymentWidget = PaymentWidget(
                activity = this@PaymentActivity,
                clientKey = "test_gck_docs_Ovk5rk1EwkEbP0W43n07xlzm",
                customerKey = it
            )
        }

        mapOf(
            binding.payButton to PaymentButtonType.PAY,
            binding.cancelButton to PaymentButtonType.CANCEL
        ).forEach { (button, type) ->
            button.setOnClickListener { paymentViewModel.selectedButton(type) }
        }
    }

    override fun observe() {
        super.observe()

        lifecycleScope.launch {
            lifecycle.repeatOnLifecycle(Lifecycle.State.STARTED) {
                launch {
                    paymentViewModel.orderId.collect { orderId ->
                        orderId?.let {
                            paymentWidget.apply {
                                renderPaymentMethods(
                                    method = binding.tossPaymentMethod,
                                    amount = PaymentMethod.Rendering.Amount(value = paymentViewModel.price.value),
                                    paymentWidgetStatusListener = object :
                                        PaymentWidgetStatusListener {
                                        override fun onFail(fail: TossPaymentResult.Fail) {
                                            Log.d(
                                                "Payment",
                                                "onFail: ${fail.errorCode} / ${fail.errorMessage}"
                                            )
                                        }

                                        override fun onLoad() {
                                            Log.d("Payment", "onLoad: load")
                                        }
                                    }
                                )
                                renderAgreement(binding.tossAgreement)
                            }
                        }
                    }
                }

                launch {
                    paymentViewModel.infoDisplay.collect { data ->
                        data?.let {
                            binding.productText.text = data.first
                            binding.priceText.text = data.second.toString()
                        }
                    }
                }

                launch {
                    paymentViewModel.paySelected.collect { data ->
                        paymentWidget.requestPayment(
                            paymentInfo = PaymentMethod.PaymentInfo(
                                data.first.toString(),
                                data.second.toString()
                            ),
                            paymentCallback = object : PaymentCallback {
                                override fun onPaymentFailed(fail: TossPaymentResult.Fail) {
                                    if (fail.errorCode == "PAY_PROCESS_CANCELED") {
                                        setResult(
                                            RESULT_CANCELED,
                                            Intent().putExtra(PaymentExtra.STATUS.key, "cancel")
                                        )
                                    } else {
                                        setResult(
                                            RESULT_CANCELED, Intent()
                                                .putExtra(PaymentExtra.STATUS.key, "fail")
                                                .putExtra("message", fail.errorMessage)
                                        )
                                    }
                                    finish()
                                }

                                override fun onPaymentSuccess(success: TossPaymentResult.Success) {
                                    setResult(
                                        RESULT_OK,
                                        Intent().putExtra(PaymentExtra.STATUS.key, "success")
                                    )
                                    finish()
                                }
                            }
                        )
                    }
                }

                launch {
                    paymentViewModel.cancelSelected.collect {
                        setResult(
                            RESULT_CANCELED,
                            Intent().putExtra(PaymentExtra.STATUS.key, "cancel")
                        )
                        finish()
                    }
                }
            }
        }
    }
}


enum class PaymentButtonType {
    PAY,
    CANCEL
}