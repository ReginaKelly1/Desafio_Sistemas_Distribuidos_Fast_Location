import 'package:hive/hive.dart';

part 'address_model.g.dart';

@HiveType(typeId: 0)
class AddressModel extends HiveObject {
  @HiveField(0)
  final String cep;

  @HiveField(1)
  final String logradouro;

  @HiveField(2)
  final String complemento;

  @HiveField(3)
  final String bairro;

  @HiveField(4)
  final String localidade;

  @HiveField(5)
  final String uf;

  @HiveField(6)
  final String ibge;

  @HiveField(7)
  final String gia;

  @HiveField(8)
  final String ddd;

  @HiveField(9)
  final String siafi;

  @HiveField(10)
  final DateTime consultedAt;

  AddressModel({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.ibge,
    required this.gia,
    required this.ddd,
    required this.siafi,
    required this.consultedAt,
  });

  // Factory constructor para criar a partir de JSON
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      cep: json['cep'] ?? '',
      logradouro: json['logradouro'] ?? '',
      complemento: json['complemento'] ?? '',
      bairro: json['bairro'] ?? '',
      localidade: json['localidade'] ?? '',
      uf: json['uf'] ?? '',
      ibge: json['ibge'] ?? '',
      gia: json['gia'] ?? '',
      ddd: json['ddd'] ?? '',
      siafi: json['siafi'] ?? '',
      consultedAt: DateTime.now(),
    );
  }

  // Método para converter para JSON
  Map<String, dynamic> toJson() {
    return {
      'cep': cep,
      'logradouro': logradouro,
      'complemento': complemento,
      'bairro': bairro,
      'localidade': localidade,
      'uf': uf,
      'ibge': ibge,
      'gia': gia,
      'ddd': ddd,
      'siafi': siafi,
    };
  }

  // Getter para endereço completo
  String get fullAddress {
    final parts = <String>[];
    
    if (logradouro.isNotEmpty) parts.add(logradouro);
    if (complemento.isNotEmpty) parts.add(complemento);
    if (bairro.isNotEmpty) parts.add(bairro);
    if (localidade.isNotEmpty && uf.isNotEmpty) {
      parts.add('$localidade - $uf');
    }
    if (cep.isNotEmpty) parts.add('CEP: $cep');
    
    return parts.join(', ');
  }

  // Getter para endereço sem CEP
  String get addressWithoutCep {
    final parts = <String>[];
    
    if (logradouro.isNotEmpty) parts.add(logradouro);
    if (complemento.isNotEmpty) parts.add(complemento);
    if (bairro.isNotEmpty) parts.add(bairro);
    if (localidade.isNotEmpty && uf.isNotEmpty) {
      parts.add('$localidade - $uf');
    }
    
    return parts.join(', ');
  }

  // Verificar se o endereço está vazio
  bool get isEmpty {
    return logradouro.isEmpty && 
           bairro.isEmpty && 
           localidade.isEmpty && 
           uf.isEmpty;
  }

  @override
  String toString() {
    return 'AddressModel(cep: $cep, logradouro: $logradouro, localidade: $localidade, uf: $uf)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AddressModel && other.cep == cep;
  }

  @override
  int get hashCode => cep.hashCode;
}