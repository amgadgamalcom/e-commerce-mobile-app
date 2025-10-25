import 'package:balacona/core/core.dart';
import 'package:balacona/src/orders/domain/repo/order_repo.dart';
import 'package:dio/dio.dart';

class ReportOrderUseCase extends IUseCase<void, ReportOrderUseCaseParams> {
  final OrderRepo repository;
  ReportOrderUseCase(this.repository);

  @override
  DomainServiceType<void> call(ReportOrderUseCaseParams params) {
    return repository.reportOrder(params);
  }
}

class ReportOrderUseCaseParams {
  final int orderId;
  final String subject;
  final String description;
  final AttachmentEntity? image;

  ReportOrderUseCaseParams({
    required this.orderId,
    required this.subject,
    required this.description,
    this.image,
  });
  Map<String, dynamic> toJson() {
    final data = {
      "id": orderId,
      "title": subject,
      "content": description,
    };
    if (image != null) {
      final imageFile = MultipartFile.fromFileSync(image!.path);
      data.addAll({"image": imageFile});
    }
    return data;
  }
}
