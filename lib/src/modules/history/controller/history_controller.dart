import 'package:mobx/mobx.dart';
import '../../home/model/address_model.dart';
import '../../home/service/address_service.dart';

part 'history_controller.g.dart';

class HistoryController = _HistoryControllerBase with _$HistoryController;

abstract class _HistoryControllerBase with Store {
  final AddressService _service = AddressService();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  List<AddressModel> addresses = <AddressModel>[];

  @observable
  Map<String, dynamic> statistics = {};

  @action
  Future<void> loadHistory() async {
    isLoading = true;
    errorMessage = null;

    try {
      addresses = await _service.getSearchHistory();
      statistics = await _service.getHistoryStatistics();
    } catch (e) {
      errorMessage = 'Erro ao carregar histórico: $e';
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> removeAddress(String cep) async {
    try {
      await _service.removeFromHistory(cep);
      await loadHistory(); // Recarrega a lista
    } catch (e) {
      errorMessage = 'Erro ao remover endereço: $e';
    }
  }

  @action
  Future<void> clearHistory() async {
    try {
      await _service.clearSearchHistory();
      addresses.clear();
      statistics.clear();
    } catch (e) {
      errorMessage = 'Erro ao limpar histórico: $e';
    }
  }

  @action
  void clearError() {
    errorMessage = null;
  }

  @computed
  bool get hasAddresses => addresses.isNotEmpty;

  @computed
  int get totalAddresses => statistics['totalAddresses'] ?? 0;

  @computed
  int get uniqueCities => statistics['uniqueCities'] ?? 0;

  @computed
  int get uniqueStates => statistics['uniqueStates'] ?? 0;

  @computed
  DateTime? get lastConsultedAt => statistics['lastConsultedAt'];

  // Inicializar dados
  Future<void> init() async {
    await loadHistory();
  }

  void dispose() {
    // Cleanup se necessário
  }
}