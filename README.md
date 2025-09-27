# FastLocation

Este projeto foi desenvolvido como parte do desafio da disciplina de Sistemas Móveis e Distribuídos. O objetivo era criar um app para consulta de CEP e endereços que ajudasse os entregadores da empresa FastDelivery.

## O que o app faz

- Consulta CEP na API do ViaCEP
- Mostra os dados do endereço de forma organizada
- Salva as consultas no celular (funciona offline)
- Tem uma tela de histórico com estatísticas
- Interface bonita e fácil de usar

## Tecnologias que usei

- **Flutter** - Para criar o app
- **MobX** - Para gerenciar o estado (deixa tudo reativo)
- **Hive** - Banco de dados local (mais rápido que SQLite)
- **Dio** - Para fazer as requisições HTTP
- **API ViaCEP** - Para buscar os dados dos endereços

## Como executar

Precisa ter o Flutter instalado na máquina.

1. Baixe as dependências:
```bash
flutter pub get
```

2. Gere os arquivos necessários (MobX e Hive):
```bash
flutter packages pub run build_runner build
```

3. Execute:
```bash
flutter run
```

## Estrutura que criei

Organizei tudo seguindo uma arquitetura limpa:

```
lib/
├── main.dart              # Arquivo principal
└── src/
    ├── shared/            # Coisas que uso em todo lugar
    │   ├── colors/        # Cores do app
    │   ├── metrics/       # Tamanhos e espaçamentos
    │   └── storage/       # Configuração do banco local
    ├── routes/            # Rotas de navegação
    ├── http/              # Configuração da API
    └── modules/           # Módulos do app
        ├── initial/       # Tela de abertura
        ├── home/          # Tela principal
        └── history/       # Tela de histórico
```

## Principais funcionalidades

**Tela Principal:**
- Digite um CEP e veja o endereço completo
- Busca rápida na API do ViaCEP
- Salva automaticamente no histórico
- Mostra mensagens de erro quando o CEP não existe

**Tela de Histórico:**
- Ve todas as consultas que já fez
- Estatísticas legais (quantas cidades, estados, etc.)
- Pode apagar consultas individuais
- Botão para limpar tudo

**Recursos extras:**
- Funciona offline (usa o que já foi consultado)
- Interface bonita e animada
- Código bem organizado e comentado

---

*Projeto desenvolvido para a disciplina de Sistemas Móveis e Distribuídos*
