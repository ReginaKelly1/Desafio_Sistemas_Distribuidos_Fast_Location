// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'history_controller.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$HistoryController on _HistoryControllerBase, Store {
  Computed<bool>? _$hasAddressesComputed;

  @override
  bool get hasAddresses =>
      (_$hasAddressesComputed ??= Computed<bool>(() => super.hasAddresses,
              name: '_HistoryControllerBase.hasAddresses'))
          .value;
  Computed<int>? _$totalAddressesComputed;

  @override
  int get totalAddresses =>
      (_$totalAddressesComputed ??= Computed<int>(() => super.totalAddresses,
              name: '_HistoryControllerBase.totalAddresses'))
          .value;
  Computed<int>? _$uniqueCitiesComputed;

  @override
  int get uniqueCities =>
      (_$uniqueCitiesComputed ??= Computed<int>(() => super.uniqueCities,
              name: '_HistoryControllerBase.uniqueCities'))
          .value;
  Computed<int>? _$uniqueStatesComputed;

  @override
  int get uniqueStates =>
      (_$uniqueStatesComputed ??= Computed<int>(() => super.uniqueStates,
              name: '_HistoryControllerBase.uniqueStates'))
          .value;
  Computed<DateTime?>? _$lastConsultedAtComputed;

  @override
  DateTime? get lastConsultedAt => (_$lastConsultedAtComputed ??=
          Computed<DateTime?>(() => super.lastConsultedAt,
              name: '_HistoryControllerBase.lastConsultedAt'))
      .value;

  late final _$isLoadingAtom =
      Atom(name: '_HistoryControllerBase.isLoading', context: context);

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
      Atom(name: '_HistoryControllerBase.errorMessage', context: context);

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

  late final _$addressesAtom =
      Atom(name: '_HistoryControllerBase.addresses', context: context);

  @override
  List<AddressModel> get addresses {
    _$addressesAtom.reportRead();
    return super.addresses;
  }

  @override
  set addresses(List<AddressModel> value) {
    _$addressesAtom.reportWrite(value, super.addresses, () {
      super.addresses = value;
    });
  }

  late final _$statisticsAtom =
      Atom(name: '_HistoryControllerBase.statistics', context: context);

  @override
  Map<String, dynamic> get statistics {
    _$statisticsAtom.reportRead();
    return super.statistics;
  }

  @override
  set statistics(Map<String, dynamic> value) {
    _$statisticsAtom.reportWrite(value, super.statistics, () {
      super.statistics = value;
    });
  }

  late final _$loadHistoryAsyncAction =
      AsyncAction('_HistoryControllerBase.loadHistory', context: context);

  @override
  Future<void> loadHistory() {
    return _$loadHistoryAsyncAction.run(() => super.loadHistory());
  }

  late final _$removeAddressAsyncAction =
      AsyncAction('_HistoryControllerBase.removeAddress', context: context);

  @override
  Future<void> removeAddress(String cep) {
    return _$removeAddressAsyncAction.run(() => super.removeAddress(cep));
  }

  late final _$clearHistoryAsyncAction =
      AsyncAction('_HistoryControllerBase.clearHistory', context: context);

  @override
  Future<void> clearHistory() {
    return _$clearHistoryAsyncAction.run(() => super.clearHistory());
  }

  late final _$_HistoryControllerBaseActionController =
      ActionController(name: '_HistoryControllerBase', context: context);

  @override
  void clearError() {
    final _$actionInfo = _$_HistoryControllerBaseActionController.startAction(
        name: '_HistoryControllerBase.clearError');
    try {
      return super.clearError();
    } finally {
      _$_HistoryControllerBaseActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
isLoading: ${isLoading},
errorMessage: ${errorMessage},
addresses: ${addresses},
statistics: ${statistics},
hasAddresses: ${hasAddresses},
totalAddresses: ${totalAddresses},
uniqueCities: ${uniqueCities},
uniqueStates: ${uniqueStates},
lastConsultedAt: ${lastConsultedAt}
    ''';
  }
}
