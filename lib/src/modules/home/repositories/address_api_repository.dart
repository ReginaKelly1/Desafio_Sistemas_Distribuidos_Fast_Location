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
      
      if (cleanCep.length != 8) {
        throw Exception('CEP deve conter 8 dígitos');
      }

      final response = await _dio.get('/$cleanCep/json/');
      
      if (response.data['erro'] != null) {
        return null; // CEP não encontrado
      }

      return AddressModel.fromJson(response.data);
    } on DioError catch (e) {
      throw Exception('Erro na consulta: ${e.message}');
    } catch (e) {
      throw Exception('Erro inesperado: $e');
    }
  }

  // Buscar CEPs por endereço (máximo 50 resultados)
  Future<List<AddressModel>> getAddressesByLocation({
    required String uf,
    required String city,
    required String street,
  }) async {
    try {
      if (uf.length != 2 || city.length < 3 || street.length < 3) {
        throw Exception('UF deve ter 2 caracteres, cidade e rua pelo menos 3');
      }

      final response = await _dio.get('/$uf/$city/$street/json/');
      
      if (response.data is List && response.data.isEmpty) {
        return []; // Nenhum resultado encontrado
      }

      final List<dynamic> data = response.data as List;
      return data.map((json) => AddressModel.fromJson(json)).toList();
    } on DioError catch (e) {
      throw Exception('Erro na consulta: ${e.message}');
    } catch (e) {
      throw Exception('Erro inesperado: $e');
    }
  }
}