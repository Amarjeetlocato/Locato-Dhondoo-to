import 'package:locato/features/services/domain/entities/service_model.dart';

abstract class ServiceRepository {
  Future<List<ServiceModel>> getServices(
      {String? businessId,
      double? lat,
      double? lon,
      double? radiusKm,
      String? query});
  Future<ServiceModel> getServiceDetail(String serviceId);
  Future<void> addService(Map<String, dynamic> serviceData);
  Future<void> updateService(
      String serviceId, Map<String, dynamic> serviceData);
  Future<void> deleteService(String serviceId);
}
