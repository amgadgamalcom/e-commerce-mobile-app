import 'package:balacona/src/cart/domain/entity/payment_entity.dart';

class PaymentModel  extends PaymentEntity{

  PaymentModel({required super.status, required super.message, required super.data});

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      status: json['status'],
      message: json['message'],
      data: InvoiceDataModel.fromJson(json['data']),
    );
  }
}

class InvoiceDataModel extends InvoiceDataEntity {


  InvoiceDataModel({
    required super.modelId, 
    required super.invoice, required super.payId, required super.tax, required super.amount});

  factory InvoiceDataModel.fromJson(Map<String, dynamic> json) {
    return InvoiceDataModel(
      invoice: InvoiceModel.fromJson(json['invoice']),
      payId: json['pay_id'],
      modelId:json['model_id'], 
      tax: (json['tax'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
    );
  }
}

class InvoiceModel extends InvoiceEntity {


  InvoiceModel({required super.invoiceURL, required super.invoiceId});

  factory InvoiceModel.fromJson(Map<String, dynamic> json) {
    return InvoiceModel(
      invoiceURL: json['invoiceURL'],
      invoiceId: json['invoiceId'].toString(),
    );
  }
}
