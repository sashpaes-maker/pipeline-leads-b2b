# Entrega 1: fonte única da verdade e deduplicação

## 1. Arquitetura

```mermaid
flowchart LR
  subgraph ENT[Entrada]
    C["LP · Meta<br/>WhatsApp · App"]
  end
  C --> W["Webhook<br/>grava o evento como chegou"]
  W --> D["Deduplicação<br/>pessoa e empresa"]
  D --> B[("Banco<br/>eventos e toques")]
  B --> T{"Triagem<br/>regras + agente"}
  T -->|pode responder| R["Resposta automática<br/>em até 15 min"]
  T -->|dúvida ou bloqueio| H["Pessoa responsável"]
  T --> HS["HubSpot<br/>Key Accounts · Pipe Imobiliária<br/>único lugar de trabalho do time"]
  B -.->|só dado faltante| E["Enriquecimento<br/>nova tentativa após 429"]
  E -.-> B
  V["Vigia do prazo<br/>5 · 10 · 12 min"] -.->|alerta| H
  B -.-> V
  P["Planilha da operação"] -.->|importada uma vez e desligada| HS
  M["Monitor externo"] -.->|avisa se o sistema parar| H
```

**Quem é dono de cada dado**

| Dado | Dono |
|---|---|
| Evento recebido, toques e origem | Banco (só a automação escreve) |
| Estágio, responsável e resultado do contato | HubSpot (o time trabalha só aqui) |
| Planilha da operação | Nenhum: importada uma vez, com revisão humana, e desligada após duas semanas sem divergência |

## 2. Regra de deduplicação entre os dois funis

```mermaid
flowchart TD
  A["Evento novo"] --> I{"id_evento<br/>já recebido?"}
  I -->|sim| X["Ignora a repetição"]
  I -->|não| Q{"Tem email?"}
  Q -->|sim| K{"Email em minúsculas<br/>já existe?"}
  K -->|sim| S["Mesma pessoa:<br/>soma o toque"]
  K -->|não| N["Pessoa nova, ligada<br/>à empresa pelo domínio"]
  Q -->|não| L["Empresa provável:<br/>pede email corporativo<br/>e avisa o responsável"]
  L -->|informou| K
  L -->|não respondeu| H["Revisão humana"]
  S --> G{"Negócio da empresa,<br/>em qualquer funil?"}
  N --> G
  G -->|aberto| O["Mantém o negócio e avisa<br/>o responsável. Outra pessoa?<br/>Alinhar com o contato principal"]
  G -->|descartado| H
  G -->|nenhum| F{"Segmento<br/>conhecido?"}
  F -->|imobiliário| PI["Pipe Imobiliária"]
  F -->|outro| KA["Key Accounts"]
  F -->|não| Z["Responde e enriquece<br/>antes de criar o negócio"]
```

**Regras que valem para os dois funis**

1. **Uma empresa, um negócio aberto, um responsável.** Um segundo negócio só com aprovação humana.
2. **O segmento define o funil; a pontuação define a prioridade.** Conta-chave gera alerta em qualquer funil.
3. **Email pessoal (Gmail, Hotmail) não identifica empresa.** O sistema pede o email corporativo.
4. **Chave única no banco** para evento, email e domínio. Dois eventos simultâneos não criam dois registros.
5. **Outra pessoa da mesma empresa** entra no mesmo negócio. O responsável recebe a tarefa de alinhar com o contato principal antes de avançar. O sistema não avisa o contato principal sozinho, porque pode haver sigilo.
6. **Lead descartado que volta** é revisado por uma pessoa dentro do SLA. Descarte por engano ou há até 30 dias: reabre o negócio. Há mais de 30 dias: cria outro, ligado ao antigo. Motivo definitivo (spam, concorrente, pediu para não ser contatado): só registra o toque.
7. **Registros antigos duplicados** (C04 e C05): fica um negócio, com o histórico dos dois. O estágio é confirmado por uma pessoa na importação única da planilha.

**Premissas:** o enunciado não define os critérios dos funis. Li Key Accounts como contas estratégicas e Pipe Imobiliária como segmento. CRM e planilha são tratados como o estado atual, depois dos 20 eventos. O prazo de 30 dias é uma sugestão, a calibrar com o ciclo de venda.
