import '../model/address_model.dart';
import '../repositories/address_api_repository.dart';
import '../repositories/address_local_repository.dart';

class AddressService {
  final AddressApiRepository _apiRepository = AddressApiRepository();
  final AddressLocalRepository _localRepository = AddressLocalRepository();

  // Buscar endereço por CEP (primeiro verifica cache, depois API)
  Future<AddressModel?> searchAddressByCep(String cep) async {
    try {
      // Primeiro, verifica no cache local
      final cachedAddress = await _localRepository.getAddressByCep(cep);
      if (cachedAddress != null) {
        // Atualiza a data de consulta
        final updatedAddress = AddressModel(
          cep: cachedAddress.cep,
          logradouro: cachedAddress.logradouro,
          complemento: cachedAddress.complemento,
          bairro: cachedAddress.bairro,
          localidade: cachedAddress.localidade,
          uf: cachedAddress.uf,
          ibge: cachedAddress.ibge,
          gia: cachedAddress.gia,
          ddd: cachedAddress.ddd,
          siafi: cachedAddress.siafi,
          consultedAt: DateTime.now(),
        );
        await _localRepository.saveAddress(updatedAddress);
        return updatedAddress;
      }

      // Se não encontrou no cache, busca na API
      final address = await _apiRepository.getAddressByCep(cep);
      if (address != null) {
        // Salva no cache local
        await _localRepository.saveAddress(address);
        return address;
      }

      return null; // CEP não encontrado
    } catch (e) {
      rethrow;
    }
  }

  // Buscar endereços por localização
  Future<List<AddressModel>> searchAddressesByLocation({
    required String uf,
    required String city,
    required String street,
  }) async {
    try {
      final addresses = await _apiRepository.getAddressesByLocation(
        uf: uf.toUpperCase(),
        city: city.toLowerCase(),
        street: street.toLowerCase(),
      );

      // Salva todos os endereços encontrados no cache
      for (final address in addresses) {
        await _localRepository.saveAddress(address);
      }

      return addresses;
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

  // Verificar se tem histórico
  Future<bool> hasSearchHistory() async {
    return await _localRepository.hasHistory();
  }

  // Obter estatísticas do histórico
  Future<Map<String, dynamic>> getHistoryStatistics() async {
    return await _localRepository.getHistoryStats();
  }

  // Validar formato de CEP
  bool isValidCep(String cep) {
    final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');
    return cleanCep.length == 8;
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