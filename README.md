FastLocation

Olá! Este é o um projeto desenvolvido para a disciplina de Sistemas Móveis e Distribuídos. Criei um aplicativo simples e funcional para consulta de CEPs, pensado especialmente para ajudar os entregadores da FastDelivery a localizarem endereços com mais agilidade.

Funcionalidades

Consulta de CEP: Basta digitar um CEP e o app exibe o endereço completo (logradouro, bairro, cidade, UF, etc.).
Integração com a API ViaCEP: Utiliza uma API gratuita, confiável e atualizada com todos os CEPs do Brasil.
Armazenamento local: Todo CEP consultado é salvo automaticamente no dispositivo.
Histórico de consultas: Uma tela dedicada permite visualizar, deletar consultas individuais ou limpar todo o histórico.
Interface intuitiva: Design limpo e focado na usabilidade, pensado para uso rápido no dia a dia.

Tecnologias utilizadas

Flutter: Escolhido por permitir o desenvolvimento multiplataforma (Android e iOS) com um único código base.
MobX: Utilizado para gerenciamento de estado — foi minha primeira experiência com essa abordagem, e me ajudou muito a manter o código organizado e reativo.
Hive: Banco de dados NoSQL local, leve e fácil de integrar, indicado pelo professor como alternativa mais simples ao SQLite.
Dio: Biblioteca para requisições HTTP, usada para se comunicar com a API do ViaCEP.
ViaCEP: API pública e gratuita para consulta de CEPs no Brasil.

Como executar o projeto

Certifique-se de ter o Flutter instalado e, em seguida, execute os seguintes comandos no terminal:

bash

1 flutter pub get
2 flutter pub run build_runner build --delete-conflicting-outputs
3 flutter run

Dica: o parâmetro --delete-conflicting-outputs evita erros comuns ao gerar os arquivos do MobX. 

Estrutura do projeto
Segui as boas práticas ensinadas em aula para manter o código limpo e escalável:

lib/main.dart: Ponto de entrada da aplicação.
src/shared/: Recursos compartilhados, como cores, estilos e constantes.
src/routes/: Definição das rotas de navegação entre telas.
src/http/: Configuração e serviços para chamadas à API (ViaCEP).
src/modules/: Cada funcionalidade (tela) foi isolada em seu próprio módulo, facilitando manutenção e testes.
Resultados alcançados

Tela inicial

Campo para digitar o CEP e botão de busca.
Exibição clara do endereço quando encontrado.
Mensagem de erro amigável caso o CEP seja inválido ou não exista.
Salvamento automático de todas as consultas.

Tela de histórico

Lista todas as consultas salvas localmente.
Opção de excluir uma entrada específica.
Botão para limpar todo o histórico de uma só vez.

Apesar do design simples, priorizei a funcionalidade e a experiência do usuário, especialmente pensando em entregadores que precisam de respostas rápidas e confiáveis.

Projeto desenvolvido para a disciplina de Sistemas Móveis e Distribuídos 


