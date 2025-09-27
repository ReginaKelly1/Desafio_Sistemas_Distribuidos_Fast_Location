// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HomeController on _HomeControllerBase, Store {
  Computed<bool>? _$hasCurrentAddressComputed;

  @override
  bool get hasCurrentAddress => (_$hasCurrentAddressComputed ??= Computed<bool>(
          () => super.hasCurrentAddress,
          name: '_HomeControllerBase.hasCurrentAddress'))
      .value;
  Computed<bool>? _$hasSearchHistoryComputed;

  @override
  bool get hasSearchHistory => (_$hasSearchHistoryComputed ??= Computed<bool>(
          () => super.hasSearchHistory,
          name: '_HomeControllerBase.hasSearchHistory'))
      .value;
  Computed<bool>? _$hasSearchResultsComputed;

  @override
  bool get hasSearchResults => (_$hasSearchResultsComputed ??= Computed<bool>(
          () => super.hasSearchResults,
          name: '_HomeControllerBase.hasSearchResults'))
      .value;
  Computed<String>? _$formattedCurrentCepComputed;

  @override
  String get formattedCurrentCep => (_$formattedCurrentCepComputed ??=
          Computed<String>(() => super.formattedCurrentCep,
              name: '_HomeControllerBase.formattedCurrentCep'))
      .value;

  late final _$isLoadingAtom =
      Atom(name: '_HomeControllerBase.isLoading', context: context);

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom =
      Atom(name: '_HomeControllerBase.errorMessage', context: context);

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$currentAddressAtom =
      Atom(name: '_HomeControllerBase.currentAddress', context: context);

  @override
  AddressModel? get currentAddress {
    _$currentAddressAtom.reportRead();
    return super.currentAddress;
  }

  @override
  set currentAddress(AddressModel? value) {
    _$currentAddressAtom.reportWrite(value, super.currentAddress, () {
      super.currentAddress = value;
    });
  }

  late final _$searchResultsAtom =
      Atom(name: '_HomeControllerBase.searchResults', context: context);

  @override
  List<AddressModel> get searchResults {
    _$searchResultsAtom.reportRead();
    return super.searchResults;
  }

  @override
  set searchResults(List<AddressModel> value) {
    _$searchResultsAtom.reportWrite(value, super.searchResults, () {
      super.searchResults = value;
    });
  }

  late final _$searchHistoryAtom =
      Atom(name: '_HomeControllerBase.searchHistory', context: context);

  @override
  List<AddressModel> get searchHistory {
    _$searchHistoryAtom.reportRead();
    return super.searchHistory;
  }

  @override
  set searchHistory(List<AddressModel> value) {
    _$searchHistoryAtom.reportWrite(value, super.searchHistory, () {
      super.searchHistory = value;
    });
  }

  late final _$showSearchResultsAtom =
      Atom(name: '_HomeControllerBase.showSearchResults', context: context);

  @override
  bool get showSearchResults {
    _$showSearchResultsAtom.reportRead();
    return super.showSearchResults;
  }

  @override
  set showSearchResults(bool value) {
    _$showSearchResultsAtom.reportWrite(value, super.showSearchResults, () {
      super.showSearchResults = value;
    });
  }

  late final _$cepQueryAtom =
      Atom(name: '_HomeControllerBase.cepQuery', context: context);

  @override
  String get cepQuery {
    _$cepQueryAtom.reportRead();
    return super.cepQuery;
  }

  @override
  set cepQuery(String value) {
    _$cepQueryAtom.reportWrite(value, super.cepQuery, () {
      super.cepQuery = value;
    });
  }

  late final _$ufQueryAtom =
      Atom(name: '_HomeControllerBase.ufQuery', context: context);

  @override
  String get ufQuery {
    _$ufQueryAtom.reportRead();
    return super.ufQuery;
  }

  @override
  set ufQuery(String value) {
    _$ufQueryAtom.reportWrite(value, super.ufQuery, () {
      super.ufQuery = value;
    });
  }

  late final _$cityQueryAtom =
      Atom(name: '_HomeControllerBase.cityQuery', context: context);

  @override
  String get cityQuery {
    _$cityQueryAtom.reportRead();
    return super.cityQuery;
  }

  @override
  set cityQuery(String value) {
    _$cityQueryAtom.reportWrite(value, super.cityQuery, () {
      super.cityQuery = value;
    });
  }

  late final _$streetQueryAtom =
      Atom(name: '_HomeControllerBase.streetQuery', context: context);

  @override
  String get streetQuery {
    _$streetQueryAtom.reportRead();
    return super.streetQuery;
  }

  @override
  set streetQuery(String value) {
    _$streetQueryAtom.reportWrite(value, super.streetQuery, () {
      super.streetQuery = value;
    });
  }

  late final _$searchByCepAsyncAction =
      AsyncAction('_HomeControllerBase.searchByCep', context: context);

  @override
  Future<void> searchByCep() {
    return _$searchByCepAsyncAction.run(() => super.searchByCep());
  }

  late final _$searchByLocationAsyncAction =
      AsyncAction('_HomeControllerBase.searchByLocation', context: context);

  @override
  Future<void> searchByLocation() {
    return _$searchByLocationAsyncAction.run(() => super.searchByLocation());
  }

  late final _$loadSearchHistoryAsyncAction =
      AsyncAction('_HomeControllerBase.loadSearchHistory', context: context);

  @override
  Future<void> loadSearchHistory() {
    return _$loadSearchHistoryAsyncAction.run(() => super.loadSearchHistory());
  }

  late final _$loadLastSearchedAddressAsyncAction = AsyncAction(
      '_HomeControllerBase.loadLastSearchedAddress',
      context: context);

  @override
  Future<void> loadLastSearchedAddress() {
    return _$loadLastSearchedAddressAsyncAction
        .run(() => super.loadLastSearchedAddress());
  }

  late final _$clearHistoryAsyncAction =
      AsyncAction('_HomeControllerBase.clearHistory', context: context);

  @override
  Future<void> clearHistory() {
    return _$clearHistoryAsyncAction.run(() => super.clearHistory());
  }

  late final _$_HomeControllerBaseActionController =
      ActionController(name: '_HomeControllerBase', context: context);

  @override
  void setCepQuery(String value) {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.setCepQuery');
    try {
      return super.setCepQuery(value);
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setLocationQuery({String? uf, String? city, String? street}) {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.setLocationQuery');
    try {
      return super.setLocationQuery(uf: uf, city: city, street: street);
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearError() {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.clearError');
    try {
      return super.clearError();
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearResults() {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.clearResults');
    try {
      return super.clearResults();
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void selectAddress(AddressModel address) {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.selectAddress');
    try {
      return super.selectAddress(address);
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setError(String message) {
    final _$actionInfo = _$_HomeControllerBaseActionController.startAction(
        name: '_HomeControllerBase.setError');
    try {
      return super.setError(message);
    } finally {
      _$_HomeControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
currentAddress: ${currentAddress},
searchResults: ${searchResults},
searchHistory: ${searchHistory},
showSearchResults: ${showSearchResults},
cepQuery: ${cepQuery},
ufQuery: ${ufQuery},
cityQuery: ${cityQuery},
streetQuery: ${streetQuery},
hasCurrentAddress: ${hasCurrentAddress},
hasSearchHistory: ${hasSearchHistory},
hasSearchResults: ${hasSearchResults},
formattedCurrentCep: ${formattedCurrentCep}
    ''';
  }
}
