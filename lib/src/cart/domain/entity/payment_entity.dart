class PaymentEntity {
  final int status;
  final String message;
  final InvoiceDataEntity data;

  PaymentEntity({required this.status, required this.message, required this.data});

  
}

class InvoiceDataEntity {
  final InvoiceEntity invoice;
  final String payId;
  final double tax;
  final double amount;
  final int modelId;

  InvoiceDataEntity({
    required this.modelId, 
    required this.invoice, required this.payId, required this.tax, required this.amount});

  
}

class InvoiceEntity {
  final String invoiceURL;
  final String invoiceId;

  InvoiceEntity({required this.invoiceURL, required this.invoiceId});

  
}
