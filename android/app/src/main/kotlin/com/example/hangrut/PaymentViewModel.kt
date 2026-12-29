package com.example.hangrut

import androidx.lifecycle.ViewModel
import androidx.lifecycle.viewModelScope
import kotlinx.coroutines.flow.MutableSharedFlow
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.asSharedFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch

class PaymentViewModel: ViewModel() {
    private val _orderId = MutableStateFlow<String?>(null)
    val orderId = _orderId.asStateFlow()
    private val _product = MutableStateFlow<String?>(null)
    private val _price = MutableStateFlow<Int>(0)
    val price = _price.asStateFlow()

    private val _infoDisplay = MutableStateFlow<Pair<String, Int>?>(null)
    val infoDisplay = _infoDisplay.asStateFlow()

    private val _paySelected = MutableSharedFlow<Pair<String?, String?>>()
    private val _cancelSelected = MutableSharedFlow<Unit>()
    val paySelected = _paySelected.asSharedFlow()
    val cancelSelected = _cancelSelected.asSharedFlow()

    fun initPayment(orderId: String) {
        _orderId.value = orderId
    }

    fun registerOrderInfo(product: String, price: Int) {
        _product.value = product
        _price.value = price

        _infoDisplay.value = Pair(product, price)
    }

    fun selectedButton(type: PaymentButtonType) {
        viewModelScope.launch {
            when(type) {
                PaymentButtonType.PAY -> _paySelected.emit(Pair(_orderId.value, _product.value))
                PaymentButtonType.CANCEL -> _cancelSelected.emit(Unit)
            }
        }
    }
}