import '../../../core/models/property_model.dart';

abstract class PropertyRepository {
  Future<List<PropertyModel>> getFeaturedProperties();
  Future<List<PropertyModel>> getProperties({
    int page = 0,
    String? type,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? search,
  });
  Future<List<PropertyModel>> getMyProperties(String ownerId);
  Future<PropertyModel> getPropertyById(String id);
  Future<PropertyModel> addProperty(PropertyModel property);
  Future<void> updateProperty(PropertyModel property);
  Future<void> deleteProperty(String id);
  Future<List<PropertyModel>> getNearbyProperties(double lat, double lng);
}
