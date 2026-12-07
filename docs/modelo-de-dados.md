# Modelo de dados

Banco: PostgreSQL, usado por meio do Supabase.
A senha não fica nestas tabelas: o login é feito pelo Supabase Auth,
que guarda apenas o hash da senha.

## Entidades

### perfis
Quem usa o app, barbeiro ou cliente.
- id: referência única à conta de login (chave primária)
- nome: texto, obrigatório
- telefone: texto, obrigatório, único
- tipo: texto, obrigatório, valores permitidos: barbeiro ou cliente
- criado em: data e hora, preenchido automaticamente

### agendamentos
Cada horário pedido pelo cliente e o seu estado.
- id: número gerado automaticamente (chave primária)
- cliente id: referência a perfis, obrigatório
- data hora: data e hora, obrigatória
- tipo servico: texto, obrigatório (corte, barba ou corte e barba)
- status: texto, valores permitidos: aguardando, confirmado,
  cancelado ou realizado
- Regra: data hora é única entre agendamentos que não estão cancelados,
  para evitar dois clientes no mesmo horário.

### servicos_realizados
Histórico do que foi feito em cada atendimento.
- id: número gerado automaticamente (chave primária)
- agendamento id: referência a agendamentos, obrigatório, único
- data realizacao: data, obrigatória
- observacao: texto, opcional
- Regra: só pode existir para um agendamento que estava confirmado.

### feedbacks
Avaliação do cliente e resposta do barbeiro.
- id: número gerado automaticamente (chave primária)
- servico id: referência a servicos_realizados, obrigatório, único
- nota: número inteiro de 1 a 5, obrigatório
- comentario: texto, opcional
- resposta: texto, opcional (só o barbeiro preenche)
- criado em e respondido_em: data e hora
- Regra: um feedback por serviço realizado.

### mensagens
Mensagens simples de atendimento (requisito desejável, RF08).
- id: número gerado automaticamente (chave primária)
- remetente id e destinatario_id: referências a perfis, obrigatórias
- texto: texto, obrigatório, só texto (sem imagem, áudio ou vídeo)
- enviado em: data e hora, preenchido automaticamente
- lida: valor lógico, padrão falso
- Regra: remetente e destinatário não podem ser a mesma pessoa.

## Relacionamentos
- Um cliente (perfis) tem muitos agendamentos.
- Um agendamento realizado gera um servico_realizado.
- Um servico realizado recebe no máximo um feedback.
- Um perfil envia e recebe muitas mensagens.

## Proteção dos dados
- Row Level Security (RLS) ativo em todas as tabelas, com negação
  por padrão.
- O cliente só acessa os próprios agendamentos, feedbacks e mensagens.
- Só o barbeiro altera o status de agendamentos, registra o atendimento
  e responde feedbacks.

## Minimização de dados
- Coletados: nome, telefone e e-mail de login.
- Não coletados: CPF, endereço, data de nascimento e localização.

## Evolução fora do escopo inicial
- Tabela de pagamentos, quando o pagamento online sair do escopo.
- Tabela de avaliações.
