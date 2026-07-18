import '../../../core/models/property_model.dart';
import '../domain/property_repository.dart';

/// Mock Property Repository - works without Firebase
class MockPropertyRepository implements PropertyRepository {
  @override
  Future<List<PropertyModel>> getFeaturedProperties() async {
    await Future.delayed(const Duration(seconds: 1));
    return _getDummyProperties().take(6).toList();
  }

  @override
  Future<List<PropertyModel>> getProperties({
    int page = 0,
    String? type,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? search,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _getDummyProperties();
  }

  @override
  Future<List<PropertyModel>> getMyProperties(String ownerId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getDummyProperties().take(3).toList();
  }

  @override
  Future<PropertyModel> getPropertyById(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getDummyProperties().first;
  }

  @override
  Future<PropertyModel> addProperty(PropertyModel property) async {
    await Future.delayed(const Duration(seconds: 1));
    return property.copyWith(id: 'new_${DateTime.now().millisecondsSinceEpoch}');
  }

  @override
  Future<void> updateProperty(PropertyModel property) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<void> deleteProperty(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<List<PropertyModel>> getNearbyProperties(double lat, double lng) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _getDummyProperties().take(5).toList();
  }

  List<PropertyModel> _getDummyProperties() {
    final now = DateTime.now();
    return [
      PropertyModel(
        id: '1',
        ownerId: 'owner1',
        ownerName: 'Rahul Sharma',
        title: 'Premium PG in Koramangala',
        description:
            'Fully furnished premium PG with all amenities. AC rooms, WiFi, meals included. Located in the heart of Koramangala with easy access to IT parks.',
        type: 'PG',
        price: 12000,
        images: [
          'https://images.unsplash.com/photo-1555854877-bab0e564b8d5?w=800',
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        ],
        address: '12th Main, Koramangala',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560034',
        latitude: 12.9352,
        longitude: 77.6245,
        amenities: ['WiFi', 'AC', 'Meals', 'Laundry', 'CCTV', 'Parking'],
        genderPreference: 'Male',
        occupancyType: 'Single',
        totalRooms: 20,
        availableRooms: 5,
        isAvailable: true,
        isVerified: true,
        isFeatured: true,
        rating: 4.8,
        reviewCount: 124,
        viewCount: 1240,
        createdAt: now,
        updatedAt: now,
      ),
      PropertyModel(
        id: '2',
        ownerId: 'owner2',
        ownerName: 'Priya Patel',
        title: 'Cozy Hostel near IT Park',
        description:
            'Budget-friendly hostel with modern amenities. Perfect for working professionals. Close to Electronic City IT parks.',
        type: 'Hostel',
        price: 7500,
        images: [
          'https://images.unsplash.com/photo-1631049307264-da0ec9d70304?w=800',
          'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800',
        ],
        address: 'Electronic City Phase 1',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560100',
        latitude: 12.8399,
        longitude: 77.6770,
        amenities: ['WiFi', 'Parking', 'Security', 'Power Backup', 'Geyser'],
        genderPreference: 'Any',
        occupancyType: 'Double',
        totalRooms: 30,
        availableRooms: 8,
        isAvailable: true,
        isVerified: true,
        isFeatured: true,
        rating: 4.5,
        reviewCount: 89,
        viewCount: 890,
        createdAt: now,
        updatedAt: now,
      ),
      PropertyModel(
        id: '3',
        ownerId: 'owner3',
        ownerName: 'Amit Kumar',
        title: '2BHK Flat for Sharing',
        description:
            'Spacious 2BHK flat available for sharing. Fully furnished with modern kitchen. Great for small families or working professionals.',
        type: 'Flat',
        price: 18000,
        images: [
          'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800',
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
        ],
        address: 'HSR Layout Sector 2',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560102',
        latitude: 12.9116,
        longitude: 77.6474,
        amenities: ['WiFi', 'AC', 'Parking', 'Gym', 'Swimming Pool', 'Security'],
        genderPreference: 'Any',
        occupancyType: 'Single',
        totalRooms: 2,
        availableRooms: 1,
        isAvailable: true,
        isVerified: true,
        isFeatured: true,
        rating: 4.7,
        reviewCount: 45,
        viewCount: 560,
        createdAt: now,
        updatedAt: now,
      ),
      PropertyModel(
        id: '4',
        ownerId: 'owner4',
        ownerName: 'Sneha Reddy',
        title: 'Girls PG with Meals',
        description:
            'Safe and secure girls PG with home-cooked meals. Near metro station. 24/7 security and CCTV surveillance.',
        type: 'PG',
        price: 9500,
        images: [
          'https://images.unsplash.com/photo-1484154218962-a197022b5858?w=800',
        ],
        address: 'Indiranagar 100ft Road',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560038',
        latitude: 12.9784,
        longitude: 77.6408,
        amenities: ['WiFi', 'Meals', 'CCTV', 'Geyser', 'Housekeeping', 'Laundry'],
        genderPreference: 'Female',
        occupancyType: 'Single',
        totalRooms: 15,
        availableRooms: 3,
        isAvailable: true,
        isVerified: true,
        isFeatured: false,
        rating: 4.9,
        reviewCount: 67,
        viewCount: 780,
        createdAt: now,
        updatedAt: now,
      ),
      PropertyModel(
        id: '5',
        ownerId: 'owner5',
        ownerName: 'Vikram Singh',
        title: 'Luxury Studio Apartment',
        description:
            'Premium studio apartment with all modern amenities. Perfect for singles or couples. Fully furnished with AC, WiFi, and kitchen.',
        type: 'Studio',
        price: 22000,
        images: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        ],
        address: 'Whitefield Main Road',
        city: 'Bangalore',
        state: 'Karnataka',
        pincode: '560066',
        latitude: 12.9698,
        longitude: 77.7499,
        amenities: ['WiFi', 'AC', 'Parking', 'Gym', 'Security', 'Power Backup'],
        genderPreference: 'Any',
        occupancyType: 'Single',
        totalRooms: 10,
        availableRooms: 2,
        isAvailable: true,
        isVerified: true,
        isFeatured: true,
        rating: 4.6,
        reviewCount: 32,
        viewCount: 450,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }
}
