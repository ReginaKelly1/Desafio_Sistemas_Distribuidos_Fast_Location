class AppRoutes {
  static const String initial = '/';
  static const String home = '/home';
  static const String history = '/history';
  static const String addressDetails = '/address-details';

  // Método para facilitar a navegação
  static Map<String, String> get routes => {
    initial: 'Tela Inicial',
    home: 'Página Principal',
    history: 'Histórico',
    addressDetails: 'Detalhes do Endereço',
  };
}