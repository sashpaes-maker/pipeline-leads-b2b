# Pipeline de leads B2B

Caso prático com dados fictícios: receber leads de quatro canais, evitar duplicidade entre dois funis, responder em até 15 minutos e reconciliar o CRM com a planilha da operação.

## O que foi pedido e onde está

| Pedido | Arquivo |
|---|---|
| Diagrama da fonte única e da regra de duplicidade | [entrega-1-diagrama.md](entrega-1-diagrama.md) |
| Script executável | [pipeline.py](pipeline.py) e [teste_pipeline.py](teste_pipeline.py) |
| SQL de reconciliação | [reconciliacao.sql](reconciliacao.sql) e [rodar_sql.py](rodar_sql.py) |
| Nota executiva | [nota-executiva.md](nota-executiva.md) |

Complementos: [resultados.md](resultados.md) traz os 20 leads, um a um, e a comparação entre CRM e planilha. [decisoes.md](decisoes.md) traz 14 decisões, com motivo, risco e alternativa descartada, e as fontes.

## Resumo

- Os 20 contatos são de 14 empresas.
- 9 tiveram resposta automática, 9 foram assumidos por uma pessoa e 2 receberam mensagem neutra. O maior tempo foi de 12 minutos, na simulação.
- 12 das 14 empresas têm erro no CRM ou na planilha: 5 faltam no CRM e 7 têm etapa diferente.

## Onde está cada requisito no script

| Requisito | Função em `pipeline.py` |
|---|---|
| Webhook | `servidor`, `receber` |
| Idempotência | `receber` |
| Cascata de enriquecimento | `enriquecer`, `consultar` |
| Nova tentativa depois do erro 429 | `espera_retry`, `rodar_tarefa` |
| Triagem por agente e bloqueios | `regras`, `consultar_agente`, `triar` |
| Prazo de 15 minutos e reserva humana | `vigiar`, `assumir` |
| Alertas | `alertar`, `entregar_alertas`, `monitorar` |

O código precisa só de Python 3.7 ou mais novo, sem instalar pacotes. O agente real, opcional, pede Python 3.10 e um pacote. Os testes foram executados no Python 3.12. Sem Python no computador, cole o `pipeline.py` em uma célula do Google Colab e execute.

## Rodar

No Mac ou no Linux, use `python3` no lugar de `python`.

```
python pipeline.py demo       # os 20 eventos do caso, via webhook, em segundos
python teste_pipeline.py      # testes de regra, falha, prazo e SQL
python rodar_sql.py           # reconciliação entre eventos, CRM e planilha
python pipeline.py servir     # webhook em http://127.0.0.1:8080/webhook
python pipeline.py monitorar  # em outro terminal: avisa se o servidor parar
```

Com o servidor no ar, em outro terminal (PowerShell):

```powershell
Invoke-RestMethod http://127.0.0.1:8080/webhook -Method Post -ContentType application/json -Body '{"id_evento":"T1","canal":"LP","email":"pessoa@novaempresa.com.br"}'
Invoke-RestMethod http://127.0.0.1:8080/saude
```

Defina `WEBHOOK_SEGREDO` para exigir a assinatura HMAC-SHA256 do corpo no cabeçalho `X-Assinatura`.

## Agente de triagem

Por padrão, o agente é simulado, sem custo e com resultado sempre igual. Para usar um modelo real, é preciso Python 3.10 ou mais novo e uma chave de API da Anthropic na variável `ANTHROPIC_API_KEY`:

```powershell
pip install anthropic
$env:AGENTE = "claude"
python pipeline.py servir
```

O agente recebe só o canal e a mensagem, sem email nem empresa. As regras de bloqueio vêm antes dele. Se ele falhar ou responder fora do formato, uma regra responde e o plantão é avisado. A chamada ao modelo real foi testada com uma resposta simulada, não com a API.

## Alertas

Aparecem sempre no terminal. Email e Slack são opcionais.

```powershell
$env:SMTP_USUARIO = "seu-email@gmail.com"     # quem envia
$env:ALERTA_EMAIL = "quem-recebe@exemplo.com" # quem recebe
python pipeline.py testar-alerta
```

A senha é pedida na hora, sem aparecer na tela. No Gmail, use uma senha de app. Para o Slack, defina `ALERTA_URL`.

Para demonstrar os prazos sem esperar 12 minutos, use `$env:VELOCIDADE = "30"` antes de `servir`: cada minuto passa em 2 segundos.

| Falha | Quem avisa |
|---|---|
| Lead sem resposta aos 5, 10, 12 e 15 min | O próprio sistema |
| Enriquecimento, envio ou triagem falhou 4 vezes | O próprio sistema |
| Canal sem nenhum lead há 4h úteis | O próprio sistema |
| Processamento parado, sistema fora do ar ou alertas sem entrega | `monitorar`, em processo separado |

O monitor deve rodar em outra máquina: se estiver junto e a máquina cair, os dois param.

## O que é garantido

A automação responde ou escala antes de 15 minutos, enquanto o sistema e pelo menos um canal de envio estiverem no ar. Se os dois canais caírem, o evento aparece como fora do SLA, sem fingir que foi cumprido. Lead descartado que volta nunca recebe mensagem automática: uma pessoa decide.

## O que é simulado

CRM (não há conexão com o HubSpot), provedores de enriquecimento, canais de envio e o tempo que cada pessoa leva para assumir. Pontos de prioridade e prazos são premissas a calibrar.

## Uso de IA

Este case foi feito com apoio do Claude, da Anthropic, usado nas etapas de pesquisa, código, SQL, testes, diagrama e redação dos textos.

Defini as regras de negócio e as decisões, e revisei a entrega.

Os dados são fictícios. O agente de triagem do script é outro uso de IA, explicado em "Agente de triagem".
