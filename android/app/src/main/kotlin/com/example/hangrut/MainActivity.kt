package com.example.hangrut

import android.app.Activity
import android.content.Context
import android.content.Intent
import androidx.activity.result.contract.ActivityResultContract
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {
    private var pendingResult: MethodChannel.Result? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "hangrut/payment")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "order" -> {
                        val orderId = call.argument<String>("orderId")
                        val product = call.argument<String>("product")
                        val price = call.argument<Int>("price")

                        when {
                            orderId == null -> {
                                result.error("Error", "orderId null", null)
                                return@setMethodCallHandler
                            }
                            product == null -> {
                                result.error("Error", "product null", null)
                                return@setMethodCallHandler
                            }
                            price == null -> {
                                result.error("Error", "price null", null)
                                return@setMethodCallHandler
                            }
                        }

                        pendingResult = result
                        paymentLauncher.launch(
                            PaymentRequest(orderId, product, price)
                        )
                    }

                    else -> result.notImplemented()
                }
            }
    }

    private val paymentLauncher = registerForActivityResult(PaymentContract()) {
        pendingResult?.success(
            when (it) {
                PaymentStatus.Cancel -> mapOf("status" to "cancel")
                is PaymentStatus.Fail -> mapOf(
                    "status" to "fail",
                    "message" to it.message
                )
                PaymentStatus.Success -> mapOf("status" to "success")
            }
        )
        pendingResult = null
    }
}

class PaymentContract : ActivityResultContract<PaymentRequest, PaymentStatus>() {
    override fun createIntent(
        context: Context,
        input: PaymentRequest
    ): Intent {
        return Intent(context, PaymentActivity::class.java).apply {
            putExtra(PaymentExtra.ORDER_ID.key, input.orderId)
            putExtra(PaymentExtra.PRODUCT.key, input.product)
            putExtra(PaymentExtra.PRICE.key, input.price)
        }
    }

    override fun parseResult(
        resultCode: Int,
        intent: Intent?
    ): PaymentStatus {
        val status = intent?.getStringExtra(PaymentExtra.STATUS.key)

        return when {
            resultCode == Activity.RESULT_OK -> PaymentStatus.Success
            status == "fail" -> PaymentStatus.Fail(intent.getStringExtra("message").orEmpty())
            else -> PaymentStatus.Cancel
        }
    }
}

data class PaymentRequest(
    val orderId: String,
    val product: String,
    val price: Int
)

sealed class PaymentStatus {
    data object Success : PaymentStatus()
    data object Cancel : PaymentStatus()
    data class Fail(val message: String) : PaymentStatus()
}

enum class PaymentExtra(val key: String) {
    ORDER_ID("orderId"),
    PRODUCT("product"),
    PRICE("price"),
    STATUS("status")
}