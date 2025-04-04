import 'package:squareone_community/constants/app_exports.dart';
import 'dart:developer';

class DealProvider with ChangeNotifier {
  final List<Brand> _brands = [];
  final List<Ads> _ads = [];
  final List<Deal> _deals = [];
  final List<Deal> _foodDeals = [];
  List<Deal> _searchedDiscounts = [];
  List<Deal> _searchedFoodDiscounts = [];
  List<Deal> get searchedDiscounts => _searchedDiscounts;

  List<Deal> get searchedFoodDiscounts => _searchedFoodDiscounts;
  bool _loading = false;
  bool get loading => _loading;
  List<Brand> get brands => _brands;
  List<Ads> get ads => _ads;
  List<Deal> get deals => _deals;
  List<Deal> get foodDheals => _foodDeals;

  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<List<Deal>> fetchAllBrands({required context}) async {
    _fetchAds(context: context);
    if (_brands.isEmpty) {
      try {
        loading = true;
        final response = await Api.get(context: context, url: Url.allBrands);

        if (response.statusCode == 200) {
          final body = response.body;
          final Map<String, dynamic> data = jsonDecode(body);
          _brands.clear();
          for (Map<String, dynamic> brand in data['data']) {
            _brands.add(
                Brand.fromJson(brand, brand['brandid'], brand['category']));
          }
          filterFoodBrands();
          filterAllDeals();
        }
        return _deals;
      } finally {
        loading = false;
      }
    }
    return _deals;
  }

  void filterAllDeals() {
    _deals.clear();
    for (var brand in _brands) {
      for (var deal in brand.deals) {
        if (deal.dealId.isNotEmpty) {
          _deals.add(deal);
        }
      }
    }
    _searchedDiscounts = _deals;
    notifyListeners();
  }

  void searchDiscounts(String query) {
    if (query.isEmpty) {
      _searchedDiscounts = _deals;
    } else {
      final suggestion = _deals.where((deal) {
        final dealTitle = deal.dealTitle.toLowerCase();
        final input = query.toLowerCase();
        return dealTitle.contains(input);
      }).toList();
      _searchedDiscounts = suggestion;
    }
    notifyListeners();
  }

  void searchFoodDiscounts(String query) {
    if (query.isEmpty) {
      _searchedFoodDiscounts = _foodDeals;
    } else {
      final suggestion = _foodDeals.where((deal) {
        final dealTitle = deal.dealTitle.toLowerCase();
        final input = query.toLowerCase();
        return dealTitle.contains(input);
      }).toList();
      _searchedFoodDiscounts = suggestion;
    }
    notifyListeners();
  }

  final List<Brand> _foodBrands = [];
  List<Brand> get foodBrands => _foodBrands;

  void filterFoodBrands() {
    _foodDeals.clear();
    _foodBrands.clear();
    for (var brand in _brands) {
      if (brand.category == 'Food') {
        _foodBrands.add(brand);
        for (var deal in brand.deals) {
          _foodDeals.add(deal);
          log('Deal Title: ${deal.dealTitle}');
        }
      }
    }

    _searchedFoodDiscounts = _foodDeals;
    notifyListeners();
  }

  Future<void> _fetchAds({required context}) async {
    loading = true;
    try {
      final response = await Api.get(context: context, url: Url.ads);
      if (response.statusCode == 200) {
        final body = response.body;
        final Map<String, dynamic> data = jsonDecode(body);
        _ads.clear();
        for (var ad in data['data']) {
          _ads.add(Ads.fromJson(ad));
        }
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
