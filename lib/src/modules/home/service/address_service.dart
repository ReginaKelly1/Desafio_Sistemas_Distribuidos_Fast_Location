import '../model/address_model.dart';
import '../repositories/address_api_repository.dart';
import '../repositories/address_local_repository.dart';

class AddressService {
  final AddressApiRepository _apiRepository = AddressApiRepository();
  final AddressLocalRepository _localRepository = AddressLocalRepository();

  // Buscar endereço por CEP
  Future<AddressModel?> searchAddressByCep(String cep) async {
    try {
      // Busca na API
      final address = await _apiRepository.getAddressByCep(cep);
      if (address != null) {
        // Salva no histórico local
        await _localRepository.saveAddress(address);
        return address;
      }

      return null; // CEP não encontrado
    } catch (e) {
      rethrow;
    }
  }


  // Obter histórico de consultas
  Future<List<AddressModel>> getSearchHistory() async {
    return await _localRepository.getAddressesOrderedByDate();
  }

  // Obter último endereço consultado
  Future<AddressModel?> getLastSearchedAddress() async {
    return await _localRepository.getLastAddress();
  }

  // Limpar histórico
  Future<void> clearSearchHistory() async {
    await _localRepository.clearHistory();
  }

  // Remover endereço específico do histórico
  Future<void> removeFromHistory(String cep) async {
    await _localRepository.removeAddress(cep);
  }


  // Formatar CEP para exibição
  String formatCep(String cep) {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
    if (cleanCep.length == 8) {
      return '${cleanCep.substring(0, 5)}-${cleanCep.substring(5)}';
    }
    return cep;
  }
}