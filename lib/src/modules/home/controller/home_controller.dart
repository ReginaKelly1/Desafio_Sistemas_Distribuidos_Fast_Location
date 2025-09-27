import 'package:mobx/mobx.dart';
import '../model/address_model.dart';
import '../service/address_service.dart';

part 'home_controller.g.dart';

class HomeController = _HomeControllerBase with _$HomeController;

abstract class _HomeControllerBase with Store {
  final AddressService _service = AddressService();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  AddressModel? currentAddress;

  @observable
  List<AddressModel> searchResults = <AddressModel>[];

  @observable
  List<AddressModel> searchHistory = <AddressModel>[];

  @observable
  bool showSearchResults = false;

  // Campos de busca
  @observable
  String cepQuery = '';

  @observable
  String ufQuery = '';

  @observable
  String cityQuery = '';

  @observable
  String streetQuery = '';

  @action
  void setCepQuery(String value) {
    cepQuery = value;
    clearError();
  }

  @action
  void setLocationQuery({String? uf, String? city, String? street}) {
    if (uf != null) ufQuery = uf;
    if (city != null) cityQuery = city;
    if (street != null) streetQuery = street;
    clearError();
  }

  @action
  void clearError() {
    errorMessage = null;
  }

  @action
  void clearResults() {
    searchResults.clear();
    currentAddress = null;
    showSearchResults = false;
  }

  @action
  Future<void> searchByCep() async {
    if (cepQuery.trim().isEmpty) {
      setError('Digite um CEP para consultar');
      return;
    }

    if (!_service.isValidCep(cepQuery)) {
      setError('CEP deve conter 8 dígitos');
      return;
    }

    isLoading = true;
    clearError();
    clearResults();

    try {
      final address = await _service.searchAddressByCep(cepQuery);
      
      if (address != null) {
        currentAddress = address;
        await loadSearchHistory(); // Atualiza o histórico
      } else {
        setError('CEP não encontrado');
      }
    } catch (e) {
      setError(e.toString());
    } finally {
      isLoading = false;
    }
  }

  @action
  Future<void> searchByLocation() async {
    if (ufQuery.trim().isEmpty || 
        cityQuery.trim().isEmpty || 
        streetQuery.trim().isEmpty) {
      setError('Preencha UF, cidade e rua para consultar');
      return;
    }

    isLoading = true;
    clearError();
    clearResults();

    try {
      final addresses = await _service.searchAddressesByLocation(
        uf: ufQuery,
        city: cityQuery,
        street: streetQuery,
      );

      if (addresses.isNotEmpty) {
        searchResults = addresses;
        showSearchResults = true;
        await loadSearchHistory(); // Atualiza o histórico
      } else {
        setError('Nenhum endereço encontrado para esta localização');
      }
    } catch (e) {
      setError(e.toString());
    } finally {
      isLoading = false;
    }
  }

  @action
  void selectAddress(AddressModel address) {
    currentAddress = address;
    showSearchResults = false;
  }

  @action
  Future<void> loadSearchHistory() async {
    try {
      searchHistory = await _service.getSearchHistory();
    } catch (e) {
      // Não exibe erro para falha ao carregar histórico
    }
  }

  @action
  Future<void> loadLastSearchedAddress() async {
    try {
      final lastAddress = await _service.getLastSearchedAddress();
      if (lastAddress != null) {
        currentAddress = lastAddress;
      }
    } catch (e) {
      // Não exibe erro
    }
  }

  @action
  Future<void> clearHistory() async {
    try {
      await _service.clearSearchHistory();
      searchHistory.clear();
    } catch (e) {
      setError('Erro ao limpar histórico');
    }
  }

  @action
  void setError(String message) {
    errorMessage = message;
  }

  @computed
  bool get hasCurrentAddress => currentAddress != null;

  @computed
  bool get hasSearchHistory => searchHistory.isNotEmpty;

  @computed
  bool get hasSearchResults => searchResults.isNotEmpty;

  @computed
  String get formattedCurrentCep {
    if (currentAddress?.cep != null) {
      return _service.formatCep(currentAddress!.cep);
    }
    return '';
  }

  // Inicializar dados
  Future<void> init() async {
    await loadSearchHistory();
    await loadLastSearchedAddress();
  }

  void dispose() {
    // Cleanup se necessário
  }
}