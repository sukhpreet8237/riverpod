import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/core/network/api_constants.dart';
import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';

class LocationRepository {
  final ApiClient apiClient;

  LocationRepository(this.apiClient);

  Future<List<Country>> fetchCountries() async {
    final response = await apiClient.get(ApiConstants.countries);

    final List data = response.data;

    return data.map((e) => Country.fromJson(e)).toList();
  }

  Future<List<StateModel>> fetchStates(String countryCode) async {
    final response = await apiClient.get("${ApiConstants.states}$countryCode");

    final List data = response.data;
    return data.map((e) => StateModel.fromJson(e)).toList();
  }


  Future<List<City>> fetchCities(String countryCode, String stateCode) async {

    final response = await apiClient.get(
      "${ApiConstants.cities}$countryCode/$stateCode"
    );

    final List data = response.data;
    return data.map((e) => City.fromJson(e)).toList();
  }
}