import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_sm_practise/core/network/api_client.dart';
import 'package:riverpod_sm_practise/features/auth/data/location_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/location_model.dart';



/// STATE
class LocationState {

  final List<Country> countries;
  final List<StateModel> states;
  final List<City> cities;

  final Country? selectedCountry;
  final StateModel? selectedState;
  final City? selectedCity;

  const LocationState({
    this.countries = const [],
    this.states = const [],
    this.cities = const [],
    this.selectedCountry,
    this.selectedState,
    this.selectedCity,
  });

  LocationState copyWith({
    List<Country>? countries,
    List<StateModel>? states,
    List<City>? cities,
    Country? selectedCountry,
    StateModel? selectedState,
    City? selectedCity,
  }) {
    return LocationState(
      countries: countries ?? this.countries,
      states: states ?? this.states,
      cities: cities ?? this.cities,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: selectedState ?? this.selectedState,
      selectedCity: selectedCity ?? this.selectedCity,
    );
  }
}


/// VIEWMODEL
class LocationViewModel extends StateNotifier<LocationState> {

  final LocationRepository repository;

  LocationViewModel(this.repository) : super(const LocationState()) {
    fetchCountries();
  }

  /// GET COUNTRIES
  Future<void> fetchCountries() async {

    final countries = await repository.fetchCountries();

    state = state.copyWith(countries: countries);
  }

  /// SELECT COUNTRY
  Future<void> selectCountry(Country country) async {

    final states = await repository.fetchStates(country.isoCode);

    state = state.copyWith(
      selectedCountry: country,
      states: states,
      cities: [],
      selectedState: null,
      selectedCity: null,
    );
  }

  /// SELECT STATE
  Future<void> selectState(StateModel stateModel) async {

    final cities = await repository.fetchCities(
        state.selectedCountry!.isoCode,
        stateModel.isoCode
    );

    state = state.copyWith(
      selectedState: stateModel,
      cities: cities,
      selectedCity: null,
    );
  }

  /// SELECT CITY
  void selectCity(City city) {

    state = state.copyWith(
      selectedCity: city,
    );
  }
}

/// PROVIDERS (IMPORTANT: OUTSIDE CLASS)

final locationRepositoryProvider =
Provider((ref) => LocationRepository(ref.read(apiClientProvider)));

final locationProvider =
StateNotifierProvider<LocationViewModel, LocationState>(
        (ref) => LocationViewModel(ref.read(locationRepositoryProvider)));