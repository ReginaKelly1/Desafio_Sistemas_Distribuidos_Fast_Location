import '../../../shared/storage/hive_config.dart';
import '../model/address_model.dart';

class AddressLocalRepository {
  // Salvar endereço consultado
  Future<void> saveAddress(AddressModel address) async {
    final box = await HiveConfig.openBox<AddressModel>(HiveConfig.addressesBoxName);
    await box.put(address.cep, address);
  }

  // Obter todos os endereços salvos
  Future<List<AddressModel>> getAllAddresses() async {
    final box = await HiveConfig.openBox<AddressModel>(HiveConfig.addressesBoxName);
    return box.values.toList();
  }

  // Obter endereços ordenados por data (mais recentes primeiro)
  Future<List<AddressModel>> getAddressesOrderedByDate() async {
    final addresses = await getAllAddresses();
    addresses.sort((a, b) => b.consultedAt.compareTo(a.consultedAt));
    return addresses;
  }

  // Obter último endereço consultado
  Future<AddressModel?> getLastAddress() async {
    final addresses = await getAddressesOrderedByDate();
    return addresses.isNotEmpty ? addresses.first : null;
  }

  // Remover endereço específico
  Future<void> removeAddress(String cep) async {
    final box = await HiveConfig.openBox<AddressModel>(HiveConfig.addressesBoxName);
    await box.delete(cep);
  }

  // Limpar todo o histórico
  Future<void> clearHistory() async {
    await HiveConfig.clearBox(HiveConfig.addressesBoxName);
  }
}