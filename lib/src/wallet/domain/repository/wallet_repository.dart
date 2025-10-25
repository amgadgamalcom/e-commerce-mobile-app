import 'package:balacona/core/core.dart';
import 'package:balacona/src/wallet/domain/entities/transaction_entity.dart';

abstract class WalletRepository {
  DomainServiceType<List<TransactionEntity>> getTransactions();
  DomainServiceType<void> withdrawBalance();
  DomainServiceType<String> charageBalance(int amount);
}
