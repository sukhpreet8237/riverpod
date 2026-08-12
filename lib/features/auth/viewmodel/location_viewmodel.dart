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
    bool clearState = false,
    bool clearCity = false,
  }) {
    return LocationState(
      countries: countries ?? this.countries,
      states: states ?? this.states,
      cities: cities ?? this.cities,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      selectedState: clearState ? null : (selectedState ?? this.selectedState),
      selectedCity: clearCity ? null : (selectedCity ?? this.selectedCity),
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
      cities: const [],
      clearState: true,
      clearCity: true,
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
      clearCity: true,
    );
  }

  /// SELECT CITY
  void selectCity(City city) {

    state = state.copyWith(
      selectedCity: city,
    );
  }

  /// Best-effort pre-select by name — used to restore a saved
  /// country/state/city (plain strings) into the dropdowns, e.g. when
  /// editing an exhibition that was created before names were resolvable.
  Future<void> selectByNames({
    String? country,
    String? state,
    String? city,
  }) async {
    if (country == null || country.trim().isEmpty) return;

    if (this.state.countries.isEmpty) {
      await fetchCountries();
    }

    final matchedCountry = _findByName(this.state.countries, (c) => c.name, country);
    if (matchedCountry == null) return;
    await selectCountry(matchedCountry);

    if (state == null || state.trim().isEmpty) return;
    final matchedState = _findByName(this.state.states, (s) => s.name, state);
    if (matchedState == null) return;
    await selectState(matchedState);

    if (city == null || city.trim().isEmpty) return;
    final matchedCity = _findByName(this.state.cities, (c) => c.name, city);
    if (matchedCity == null) return;
    selectCity(matchedCity);
  }

  T? _findByName<T>(List<T> items, String Function(T) nameOf, String target) {
    for (final item in items) {
      if (nameOf(item).toLowerCase() == target.trim().toLowerCase()) {
        return item;
      }
    }
    return null;
  }
}

/// PROVIDERS (IMPORTANT: OUTSIDE CLASS)

final locationRepositoryProvider =
Provider((ref) => LocationRepository(ref.read(apiClientProvider)));

final locationProvider =
StateNotifierProvider<LocationViewModel, LocationState>(
        (ref) => LocationViewModel(ref.read(locationRepositoryProvider)));