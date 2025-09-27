import 'package:dio/dio.dart';
import '../../../http/dio_config.dart';
import '../model/address_model.dart';

class AddressApiRepository {
  final Dio _dio = DioConfig.instance;

  // Buscar endereço por CEP
  Future<AddressModel?> getAddressByCep(String cep) async {
    try {
      // Remove caracteres não numéricos do CEP
      final cleanCep = cep.replaceAll(RegExp(r'[^0-9]'), '');

      final response = await _dio.get('/$cleanCep/json/');
      
      if (response.data['erro'] != null) {
        return null; // CEP não encontrado
      }

      return AddressModel.fromJson(response.data);
    } catch (e) {
      throw Exception('Erro ao consultar CEP');
    }
  }

}