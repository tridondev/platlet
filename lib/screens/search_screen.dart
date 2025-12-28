import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/property_provider.dart';
import '../widgets/property_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  RangeValues _priceRange = const RangeValues(0, 1000000);

  @override
  Widget build(BuildContext context) {
    final propertyProvider = Provider.of<PropertyProvider>(context);
    final properties = propertyProvider.properties;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search & Filter'),
      ),
      body: Column(
        children: [
          // Filter Section
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Filters',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                // Location Filter
                DropdownButtonFormField<String>(
                  value: propertyProvider.selectedLocation,
                  decoration: const InputDecoration(
                    labelText: 'Location',
                    prefixIcon: Icon(Icons.location_on),
                  ),
                  items: propertyProvider.availableLocations
                      .map((location) => DropdownMenuItem(
                    value: location,
                    child: Text(location),
                  ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      propertyProvider.setLocationFilter(value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Property Type Filter
                DropdownButtonFormField<String>(
                  value: propertyProvider.selectedType,
                  decoration: const InputDecoration(
                    labelText: 'Property Type',
                    prefixIcon: Icon(Icons.home_work),
                  ),
                  items: propertyProvider.availableTypes
                      .map((type) => DropdownMenuItem(
                    value: type,
                    child: Text(type),
                  ))
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      propertyProvider.setTypeFilter(value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                // Price Range Filter
                const Text(
                  'Price Range',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                RangeSlider(
                  values: _priceRange,
                  min: 0,
                  max: 1000000,
                  divisions: 20,
                  labels: RangeLabels(
                    '₦${_priceRange.start.toInt()}',
                    '₦${_priceRange.end.toInt()}',
                  ),
                  onChanged: (values) {
                    setState(() {
                      _priceRange = values;
                    });
                  },
                  onChangeEnd: (values) {
                    propertyProvider.setPriceRange(values.start, values.end);
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₦${_priceRange.start.toInt()}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    Text(
                      '₦${_priceRange.end.toInt()}',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Clear Filters Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      setState(() {
                        _priceRange = const RangeValues(0, 1000000);
                      });
                      propertyProvider.clearFilters();
                    },
                    icon: const Icon(Icons.clear_all),
                    label: const Text('Clear All Filters'),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Results Section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${properties.length} Properties Found',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                PopupMenuButton<String>(
                  child: const Row(
                    children: [
                      Text('Sort by'),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'price_low',
                      child: Text('Price: Low to High'),
                    ),
                    const PopupMenuItem(
                      value: 'price_high',
                      child: Text('Price: High to Low'),
                    ),
                    const PopupMenuItem(
                      value: 'newest',
                      child: Text('Newest First'),
                    ),
                  ],
                  onSelected: (value) {
                    // Sorting logic can be implemented here
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Sorted by $value')),
                    );
                  },
                ),
              ],
            ),
          ),
          // Properties List
          Expanded(
            child: properties.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.home_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No properties match your filters',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Try adjusting your search criteria',
                    style: TextStyle(
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              itemCount: properties.length,
              itemBuilder: (context, index) {
                return PropertyCard(property: properties[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}