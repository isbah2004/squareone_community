import 'package:squareone_community/constants/app_exports.dart';

class DealProvider with ChangeNotifier {
  final List<Brand> _brands = [];
  bool _loading = false;
  bool get loading => _loading;
  List<Brand> get brands => _brands;

  set loading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> fetchAllBrands() async {
    loading = true;

    // try {
    final response = await Api.get(url: Url.allBrands);

    if (response.statusCode == 200) {
      final body = response.body;
      if (body != null) {
        final Map<String, dynamic> data = jsonDecode(body);
        _brands.clear();
        for (var brand in data['data']) {
          _brands.add(Brand.fromJson(brand));
        }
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
}
