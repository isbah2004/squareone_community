import 'package:squareone_community/constants/app_exports.dart';
import 'package:squareone_community/models/ads.dart';

class DealProvider with ChangeNotifier {
  final List<Brand> _brands = [];
  final List<Ads> _ads = [];
  final List<Deal> _deals = [];
  bool _loading = false;
  bool get loading => _loading;
  List<Brand> get brands => _brands;
  List<Ads> get ads => _ads;
  List<Deal> get deals => _deals;

  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> fetchAllBrands() async {
    loading = true;

    try {
      final response = await Api.get(url: Url.allBrands);

      if (response.statusCode == 200) {
        final body = response.body;
        if (body != null) {
          final Map<String, dynamic> data = jsonDecode(body);
          _brands.clear();
          for (var brand in data['data']) {
            _brands.add(Brand.fromJson(brand));
          }
          filterAllDeals();
        }
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  void filterAllDeals() {
    _deals.clear();
    for (var brand in _brands) {
      for (var deal in brand.deals) {
        _deals.add(deal);
      }
    }
    notifyListeners();
  }

  final List<Brand> _foodBrands = [];
  List<Brand> get foodBrands => _foodBrands;

  void filterFoodBrands() {
    _foodBrands.clear();
    for (var brand in _brands) {
      if (brand.category == 'Food') {
        _foodBrands.add(brand);
      }
    }
    notifyListeners();
  }

  Future<void> fetchAds() async {
    loading = true;
    try {
      final response = await Api.get(url: Url.ads);
      if (response.statusCode == 200) {
        final body = response.body;
        if (body != null) {
          final Map<String, dynamic> data = jsonDecode(body);
          _ads.clear();
          for (var ad in data['data']) {
            _ads.add(Ads.fromJson(ad));
          }
        }
      }
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
