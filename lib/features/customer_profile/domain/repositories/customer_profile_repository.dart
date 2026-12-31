import 'package:locato/features/customer_profile/domain/entities/customer_profile.dart';

abstract class CustomerProfileRepository {
  Future<CustomerProfile?> getCustomerProfileByUserId(String userId);
  Future<CustomerProfile?> updateCustomerProfile(
      String customerId, CustomerProfile profile);
}
