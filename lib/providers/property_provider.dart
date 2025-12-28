import 'package:flutter/foundation.dart';
import '../models/property.dart';

class PropertyProvider with ChangeNotifier {
  List<Property> _properties = [];
  List<Property> _filteredProperties = [];
  String _searchQuery = '';
  String _selectedLocation = 'All';
  String _selectedType = 'All';
  double _minPrice = 0;
  double _maxPrice = 1000000;

  // Getters
  List<Property> get properties => _filteredProperties.isEmpty && _searchQuery.isEmpty
      ? _properties
      : _filteredProperties;

  List<Property> get allProperties => _properties;
  String get searchQuery => _searchQuery;
  String get selectedLocation => _selectedLocation;
  String get selectedType => _selectedType;
  double get minPrice => _minPrice;
  double get maxPrice => _maxPrice;

  // Get unique locations from properties
  List<String> get availableLocations {
    final locations = _properties.map((p) => p.location).toSet().toList();
    locations.sort();
    return ['All', ...locations];
  }

  // Get unique property types
  List<String> get availableTypes {
    final types = _properties.map((p) => p.type).toSet().toList();
    types.sort();
    return ['All', ...types];
  }

  // Initialize with sample data
  PropertyProvider() {
    loadSampleProperties();
  }

  // Load sample properties (for testing without Firebase)
  void loadSampleProperties() {
    _properties = [
      Property(
        id: '1',
        title: '3 Bedroom Flat in Jos',
        description: 'Spacious 3 bedroom apartment in a serene environment with modern amenities. Perfect for families.',
        price: 350000,
        location: 'Jos North',
        type: 'Apartment',
        bedrooms: 3,
        bathrooms: 2,
        area: 120,
        images: [
          'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
          'https://images.unsplash.com/photo-1502672260066-6bc357c20b08?w=800',
        ],
        amenities: ['Parking', 'Security', 'Water', 'Generator'],
        ownerName: 'Mr. Johnson',
        ownerPhone: '08012345678',
        ownerWhatsApp: '08012345678',
        datePosted: DateTime.now().subtract(const Duration(days: 5)),
        address: '15 Zaria Road, Jos',
      ),
      Property(
        id: '2',
        title: '2 Bedroom Bungalow in Bukuru',
        description: 'Cozy 2 bedroom bungalow with a beautiful compound and ample parking space.',
        price: 250000,
        location: 'Bukuru',
        type: 'House',
        bedrooms: 2,
        bathrooms: 2,
        area: 90,
        images: [
          'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800',
          'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        ],
        amenities: ['Parking', 'Garden', 'Security'],
        ownerName: 'Mrs. Grace',
        ownerPhone: '08098765432',
        ownerWhatsApp: '08098765432',
        datePosted: DateTime.now().subtract(const Duration(days: 2)),
        address: '42 Bukuru Express, Bukuru',
      ),
      Property(
        id: '3',
        title: '4 Bedroom Duplex in Rayfield',
        description: 'Luxury 4 bedroom duplex in the heart of Rayfield with all modern facilities.',
        price: 800000,
        location: 'Rayfield',
        type: 'Duplex',
        bedrooms: 4,
        bathrooms: 3,
        area: 200,
        images: [
          'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
          'https://images.unsplash.com/photo-1600607687939-ce8a6c25118c?w=800',
        ],
        amenities: ['Parking', 'Security', 'Water', 'Generator', 'Swimming Pool', 'Gym'],
        ownerName: 'Dr. Ibrahim',
        ownerPhone: '08123456789',
        ownerWhatsApp: '08123456789',
        datePosted: DateTime.now().subtract(const Duration(days: 10)),
        address: '8 Rayfield Resort Road, Rayfield',
      ),
      Property(
        id: '4',
        title: 'Self-Contain in Terminus',
        description: 'Affordable self-contain apartment perfect for students and young professionals.',
        price: 80000,
        location: 'Terminus',
        type: 'Room',
        bedrooms: 1,
        bathrooms: 1,
        area: 25,
        images: [
          'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=800',
        ],
        amenities: ['Water', 'Prepaid Meter'],
        ownerName: 'Mr. David',
        ownerPhone: '08087654321',
        ownerWhatsApp: '08087654321',
        datePosted: DateTime.now().subtract(const Duration(days: 1)),
        address: 'Terminus Market Area',
      ),
      Property(
        id: '5',
        title: '3 Bedroom Flat in Hwolshe',
        description: 'Well-finished 3 bedroom flat in a gated estate with 24/7 security.',
        price: 400000,
        location: 'Hwolshe',
        type: 'Apartment',
        bedrooms: 3,
        bathrooms: 2,
        area: 110,
        images: [
          'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
        ],
        amenities: ['Parking', 'Security', 'Water', 'Generator', 'Estate'],
        ownerName: 'Pastor Michael',
        ownerPhone: '08034567890',
        ownerWhatsApp: '08034567890',
        datePosted: DateTime.now().subtract(const Duration(days: 7)),
        address: 'Hwolshe Estate, Jos',
      ),
    ];
    _filteredProperties = _properties;
    notifyListeners();
  }

  // Search properties
  void searchProperties(String query) {
    _searchQuery = query.toLowerCase();
    _applyFilters();
  }

  // Set location filter
  void setLocationFilter(String location) {
    _selectedLocation = location;
    _applyFilters();
  }

  // Set type filter
  void setTypeFilter(String type) {
    _selectedType = type;
    _applyFilters();
  }

  // Set price range filter
  void setPriceRange(double min, double max) {
    _minPrice = min;
    _maxPrice = max;
    _applyFilters();
  }

  // Apply all filters
  void _applyFilters() {
    _filteredProperties = _properties.where((property) {
      // Search query filter
      final matchesSearch = _searchQuery.isEmpty ||
          property.title.toLowerCase().contains(_searchQuery) ||
          property.location.toLowerCase().contains(_searchQuery) ||
          property.description.toLowerCase().contains(_searchQuery);

      // Location filter
      final matchesLocation = _selectedLocation == 'All' ||
          property.location == _selectedLocation;

      // Type filter
      final matchesType = _selectedType == 'All' ||
          property.type == _selectedType;

      // Price range filter
      final matchesPrice = property.price >= _minPrice &&
          property.price <= _maxPrice;

      return matchesSearch && matchesLocation && matchesType && matchesPrice;
    }).toList();

    notifyListeners();
  }

  // Clear all filters
  void clearFilters() {
    _searchQuery = '';
    _selectedLocation = 'All';
    _selectedType = 'All';
    _minPrice = 0;
    _maxPrice = 1000000;
    _filteredProperties = _properties;
    notifyListeners();
  }

  // Get property by ID
  Property? getPropertyById(String id) {
    try {
      return _properties.firstWhere((property) => property.id == id);
    } catch (e) {
      return null;
    }
  }

  // Add property (for future use)
  void addProperty(Property property) {
    _properties.add(property);
    _applyFilters();
  }

  // Update property (for future use)
  void updateProperty(Property property) {
    final index = _properties.indexWhere((p) => p.id == property.id);
    if (index != -1) {
      _properties[index] = property;
      _applyFilters();
    }
  }

  // Delete property (for future use)
  void deleteProperty(String id) {
    _properties.removeWhere((property) => property.id == id);
    _applyFilters();
  }
}