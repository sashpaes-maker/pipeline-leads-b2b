# Resultados da simulação

Os dados são os 20 eventos do caso. O tempo que cada pessoa leva para assumir é fictício: o resultado prova o mecanismo, não o desempenho de um time real.

## Os 20 leads

| Lead | Chegada | Canal | Contato | Empresa | Resultado | Tempo | Motivo |
|---|---|---|---|---|---|---|---|
| E01 | 09:00 | LP | ana@alfaexemplo.com.br | Alfa | Uma pessoa assumiu | 3 min | Já existe reunião |
| E02 | 09:02 | Meta | bruno@betaexemplo.com.br | Beta | Uma pessoa assumiu | 4 min | Alguém do time já está em contato |
| E03 | 09:05 | WhatsApp | Sem email | Alfa | Resposta automática | Na hora | Sem email corporativo: não dá para saber quem é |
| E04 | 09:07 | App | carla@gamaexemplo.com.br | Gama | Resposta automática | Na hora | Agente: interesse comercial |
| E05 | 09:10 | LP | bruno@betaexemplo.com.br | Beta | Uma pessoa assumiu | 4 min | Alguém do time já está em contato |
| E06 | 09:12 | Meta | diego@deltaexemplo.com.br | Delta | Resposta automática | Na hora | Agente: interesse comercial |
| E07 | 09:15 | LP | elisa@exemploimob.com.br | Exemplo Imob | Uma pessoa assumiu | 2 min | Já existe reunião |
| E08 | 09:16 | WhatsApp | elisa@exemploimob.com.br | Exemplo Imob | Uma pessoa assumiu | 2 min | Já existe reunião |
| E09 | 09:20 | App | fabio@zetaexemplo.com.br | Zeta | Mensagem neutra | 12 min | Alguém do time já está em contato |
| E10 | 09:22 | Meta | gisele@etaexemplo.com.br | Eta | Resposta automática | Na hora | Agente: interesse comercial |
| E11 | 09:25 | LP | hugo@thetaexemplo.com.br | Theta | Resposta automática | Na hora | Agente: interesse comercial |
| E12 | 09:27 | LP | ana@alfaexemplo.com.br | Alfa | Uma pessoa assumiu | 3 min | Já existe reunião |
| E13 | 09:30 | WhatsApp | ivone@exemploimob2.com.br | Exemplo Imob 2 | Mensagem neutra | 12 min | Alguém do time já está em contato |
| E14 | 09:33 | Meta | joao@kappaexemplo.com.br | Kappa | Uma pessoa assumiu | 8 min | Alguém do time já está em contato |
| E15 | 09:35 | App | Sem email | Zeta | Resposta automática | Na hora | Sem email corporativo: não dá para saber quem é |
| E16 | 09:40 | LP | laura@lambdaexemplo.com.br | Lambda | Resposta automática | Na hora | Agente falhou (TimeoutError): resposta neutra por regra |
| E17 | 09:42 | Meta | marcos@muexemplo.com.br | Mu | Uma pessoa assumiu | 11 min | Lead descartado que voltou: decidir o card: falta data ou motivo do descarte |
| E18 | 09:45 | WhatsApp | nina@nuexemplo.com.br | Nu | Resposta automática | Na hora | Agente: interesse comercial |
| E19 | 09:50 | LP | joao@kappaexemplo.com.br | Kappa | Uma pessoa assumiu | 8 min | Alguém do time já está em contato |
| E20 | 09:55 | App | otavio@omiexemplo.com.br | Omi | Resposta automática | Na hora | Agente: interesse comercial |

**Total:** 9 respostas automáticas, 9 assumidas por uma pessoa e 2 mensagens neutras.

## CRM e planilha

| Empresa | Eventos | Linhas no CRM | Linhas na planilha | Etapa no CRM | Situação na planilha | Diagnóstico |
|---|---|---|---|---|---|---|
| Alfa | 3 | 1 | 1 | Reunião | Reunião | Confere |
| Beta | 2 | 1 | 1 | Novo | Em contato | Estágio diverge |
| Delta | 1 | 1 | 1 | Novo | Sem retorno | Estágio diverge |
| Eta | 1 | 1 | 1 | Novo | Sem retorno | Estágio diverge |
| Exemplo Imob | 2 | 2 | 2 | Qualificado | Reunião | Duplicado no CRM e estágio diverge |
| Exemplo Imob 2 | 1 | 1 | 1 | Novo | Em contato | Estágio diverge |
| Gama | 1 | 0 | 1 | — | Sem retorno | Falta no CRM |
| Kappa | 2 | 1 | 1 | Novo | Em contato | Estágio diverge |
| Lambda | 1 | 0 | 1 | — | Sem retorno | Falta no CRM |
| Mu | 1 | 1 | 1 | Descartado | Descartado | Confere |
| Nu | 1 | 0 | 0 | — | — | Falta no CRM e na planilha |
| Omi | 1 | 0 | 0 | — | — | Falta no CRM e na planilha |
| Theta | 1 | 0 | 1 | — | Sem retorno | Falta no CRM |
| Zeta | 2 | 1 | 1 | Novo | Em contato | Estágio diverge |

Os 30% do enunciado são a diferença de linhas: (13 − 10) ÷ 10. A comparação por empresa mostra quais precisam de correção.

## Saída completa do script

```text
Reenvio do E01: repetido, ignorado

Evento Chegou   Min  Como foi resolvido        Motivo da decisão
E01    09:00      3  assumido por vendas-ka    já existe reunião
E02    09:02      4  assumido por vendas-ka    alguém do time já está em contato
E03    09:05      0  resposta automática       sem email corporativo: não dá para saber quem é
E04    09:07      0  resposta automática       agente: interesse comercial
E05    09:10      4  assumido por vendas-ka    alguém do time já está em contato
E06    09:12      0  resposta automática       agente: interesse comercial
E07    09:15      2  assumido por vendas-imob  já existe reunião
E08    09:16      2  assumido por vendas-imob  já existe reunião
E09    09:20     12  mensagem neutra           alguém do time já está em contato
E10    09:22      0  resposta automática       agente: interesse comercial
E11    09:25      0  resposta automática       agente: interesse comercial
E12    09:27      3  assumido por vendas-ka    já existe reunião
E13    09:30     12  mensagem neutra           alguém do time já está em contato
E14    09:33      8  assumido por vendas-ka    alguém do time já está em contato
E15    09:35      0  resposta automática       sem email corporativo: não dá para saber quem é
E16    09:40      0  resposta automática       agente falhou (TimeoutError): resposta neutra por regra
E17    09:42     11  assumido por vendas-ka    lead descartado que voltou: decidir o card: falta data ou motivo do descarte
E18    09:45      0  resposta automática       agente: interesse comercial
E19    09:50      8  assumido por vendas-ka    alguém do time já está em contato
E20    09:55      0  resposta automática       agente: interesse comercial

Alertas
  09:00 vendas-ka   alfaexemplo.com.br tem perfil de conta-chave (70 pontos): priorizar
  09:00 vendas-ka   E01 (alfaexemplo.com.br): já existe reunião
  09:00 vendas-imob exemploimob.com.br: C04, C05 unidos. Confirmar o estágio (CRM: Qualificado e Novo; planilha: Reunião e Em contato)
  09:02 vendas-ka   E02 (betaexemplo.com.br): alguém do time já está em contato
  09:05 vendas-ka   E03 (alfaexemplo.com.br): sem email corporativo: não dá para saber quem é
  09:10 vendas-ka   E05 (betaexemplo.com.br): alguém do time já está em contato
  09:15 vendas-imob exemploimob.com.br tem perfil de conta-chave (70 pontos): priorizar
  09:15 vendas-imob E07 (exemploimob.com.br): já existe reunião
  09:16 vendas-imob E08 (exemploimob.com.br): já existe reunião
  09:20 vendas-ka   E09 (zetaexemplo.com.br): alguém do time já está em contato
  09:25 vendas-ka   E09 sem resposta há 5 min
  09:27 vendas-ka   E12 (alfaexemplo.com.br): já existe reunião
  09:30 plantao     E09 sem resposta há 10 min: substituto assume
  09:30 vendas-imob E13 (exemploimob2.com.br): alguém do time já está em contato
  09:30 marketing   Canal WhatsApp com UTM incompleta em série: corrigir links e formulários
  09:32 gestor      E09: mensagem neutra enviada, ainda falta uma pessoa assumir
  09:32 plantao     enriquecer de thetaexemplo.com.br falhou 4 vezes (429): seguir à mão
  09:33 vendas-ka   E14 (kappaexemplo.com.br): alguém do time já está em contato
  09:35 vendas-imob E13 sem resposta há 5 min
  09:35 vendas-ka   E15 (zetaexemplo.com.br): sem email corporativo: não dá para saber quem é
  09:35 plantao     E03: a pessoa não informou o email, revisar manualmente
  09:35 marketing   Canal App com UTM incompleta em série: corrigir links e formulários
  09:38 vendas-ka   E14 sem resposta há 5 min
  09:40 plantao     E13 sem resposta há 10 min: substituto assume
  09:40 plantao     E16: agente falhou (TimeoutError): resposta neutra por regra
  09:42 gestor      E13: mensagem neutra enviada, ainda falta uma pessoa assumir
  09:42 vendas-ka   E17 (muexemplo.com.br): lead descartado que voltou: decidir o card: falta data ou motivo do descarte
  09:47 vendas-ka   E17 sem resposta há 5 min
  09:50 vendas-ka   kappaexemplo.com.br tem perfil de conta-chave (80 pontos): priorizar
  09:50 vendas-ka   E19 (kappaexemplo.com.br): alguém do time já está em contato
  09:52 plantao     E17 sem resposta há 10 min: substituto assume
  09:55 vendas-ka   E19 sem resposta há 5 min
  10:05 plantao     E15: a pessoa não informou o email, revisar manualmente

Saúde: {"trabalhador": "ok", "recebidos": 20, "resolvidos": 20, "fora_do_sla": 0, "tarefas_com_falha": 1, "alertas_parados": 0}
Pessoas: 14 | Empresas: 14 | Enriquecidas: 12 | Negócios criados agora: nuexemplo.com.br em Key Accounts, omiexemplo.com.br em Pipe Imobiliária
```
