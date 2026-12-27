# Decisões e fontes

## 1. Onde ficam os dados oficiais

- **O que fiz:** O time trabalha só no CRM. A planilha é importada uma vez, com revisão humana, e desligada após duas semanas sem divergência.
- **Por quê:** Dois lugares editáveis sempre vão divergir. A planilha mostra 3 empresas que o CRM não tem e resultados de contato que ele não reflete.
- **Por que não diferente:** Manter a planilha só para leitura: continuariam dois lugares para consultar.
- **Limite ou risco:** O enunciado não informa o plano do CRM nem os canais conectados.

## 2. Quem é a mesma pessoa e a mesma empresa

- **O que fiz:** Pessoa é o email corporativo e, no WhatsApp, também o telefone. Empresa é o domínio. Email pessoal não identifica empresa.
- **Por quê:** O WhatsApp não passa pelo filtro do formulário, então pode chegar contato com email pessoal ou sem email.
- **Por que não diferente:** Aceitar só email corporativo em todos os canais: perderia quem chega pelo WhatsApp.
- **Limite ou risco:** Os dados do caso não trazem telefone. Essa parte é provada por um teste à parte.

## 3. Leads sem email (E03 e E15)

- **O que fiz:** Responder pedindo o email corporativo e avisar o responsável. Sem retorno em 30 minutos, uma pessoa revisa.
- **Por quê:** Resolve boa parte dos casos sem confundir duas pessoas da mesma empresa.
- **Por que não diferente:** Unir direto pelo domínio: mais rápido, mas pode apagar um contato valioso.
- **Limite ou risco:** A pessoa pode não responder. O alerta evita que o lead fique parado.

## 4. O que são os 30%

- **O que fiz:** Os 30% do enunciado são a métrica oficial: (13 − 10) ÷ 10 linhas. Os 36% ausentes no CRM e os 86% com problema são diagnóstico.
- **Por quê:** Usa o número do enunciado e acrescenta quais empresas têm erro.
- **Por que não diferente:** Trocar a métrica oficial: confundiria a comparação.
- **Limite ou risco:** O enunciado diz “cerca de 30%”, sem a fórmula. A conta é uma interpretação e por isso aparece.

## 5. Uma empresa, um negócio aberto

- **O que fiz:** Um responsável por empresa. O segmento define o funil e a pontuação define a prioridade. Segundo negócio, só com aprovação humana.
- **Por quê:** Uma imobiliária grande cabe nos dois funis, e dois vendedores poderiam abordar a mesma empresa.
- **Por que não diferente:** Um negócio por funil: visão separada, com risco de abordagem dupla.
- **Limite ou risco:** O enunciado não explica os funis: a leitura é premissa. Nenhum lead do caso cruza os dois, então há um teste só para isso.

## 6. Outra pessoa da mesma empresa

- **O que fiz:** Entra no mesmo negócio. O responsável recebe a tarefa de alinhar com o contato principal antes de avançar.
- **Por quê:** Em venda de alto valor, o contato principal precisa saber da conversa pelo vendedor.
- **Por que não diferente:** Avisar o contato principal automaticamente: rápido, mas pode expor quem escreveu.
- **Limite ou risco:** Pode haver sigilo. Por isso o sistema não escreve sozinho para o contato principal.

## 7. Lead descartado que volta

- **O que fiz:** Uma pessoa decide, dentro dos 15 minutos. Até 30 dias, reabre o negócio; depois disso, cria outro ligado ao antigo.
- **Por quê:** Mantém o histórico e evita mensagem automática a quem pediu para não ser contatado.
- **Por que não diferente:** Criar sempre um negócio novo: perderia o motivo do descarte.
- **Limite ou risco:** Os 30 dias são sugestão, a calibrar com o ciclo de venda.

## 8. Prazo de 15 minutos

- **O que fiz:** Resposta automática a qualquer hora. Alerta aos 5 minutos, substituto aos 10 e mensagem neutra aos 12. Um monitor separado avisa se o sistema parar.
- **Por quê:** O enunciado pede resposta garantida pela automação, com uma pessoa como reserva.
- **Por que não diferente:** Garantir uma pessoa em 15 minutos: só com escala e substituto definidos.
- **Limite ou risco:** Se todos os canais caírem, o prazo estoura. O sistema registra o atraso.

## 9. Enriquecer quem e quando

- **O que fiz:** Buscar fora só o dado que falta, uma vez por empresa, do provedor mais barato para o mais caro, sem segurar a resposta.
- **Por quê:** Se o dado já existe, não se paga de novo: no máximo 14 empresas, e não 20 eventos.
- **Por que não diferente:** Enriquecer todo evento: mais caro e mais sujeito ao erro 429.
- **Limite ou risco:** Enriquecimento não recupera UTM nem descobre quem escreveu sem email.

## 10. Pontuação por volume de casos

- **O que fiz:** Quem tem mais casos por mês vem primeiro. Sem essa resposta, o porte serve de estimativa.
- **Por quê:** Quando a cobrança é por volume, o tamanho da empresa diz menos do que a quantidade de casos.
- **Por que não diferente:** Pontuar só por porte: ignora empresa pequena com muitos casos.
- **Limite ou risco:** Os pesos são premissa. Devem ser ajustados com as reuniões que acontecerem.

## 11. Papel da IA

- **O que fiz:** O agente só opina onde há ambiguidade. Bloqueios, prazo, falhas e origem do lead ficam com regras fixas.
- **Por quê:** A resposta precisa ser sempre igual quando o caso é sensível. O agente é simulado por padrão, e um modelo real pode ser ligado por configuração.
- **Por que não diferente:** Vários agentes: mais pontos de falha sem ganho claro neste caso.
- **Limite ou risco:** O agente pode errar ou cair. A saída é conferida e uma regra assume.

## 12. Origem do lead (UTM)

- **O que fiz:** Guardar todos os contatos, na ordem. Valor deduzido fica marcado como deduzido.
- **Por quê:** App e WhatsApp somam 8 eventos, e nenhum tem UTM completa: o defeito parece ser do canal, não do lead.
- **Por que não diferente:** Guardar só o primeiro e o último: perde o meio do caminho.
- **Limite ou risco:** UTM ausente pode ser falta de consentimento, e não erro. O alerta separa os dois.

## 13. Data das tabelas

- **O que fiz:** CRM e planilha são tratados como o estado depois dos 20 eventos.
- **Por quê:** O enunciado não diz a data, e a premissa precisa ficar visível.
- **Por que não diferente:** Não declarar: o número ficaria sem contexto.
- **Limite ou risco:** Se forem anteriores, as 5 ausências no CRM podem ser só leads novos, não perda.

## 14. Quem precisa de tela própria

- **O que fiz:** Só quem opera o agente. Vendedor recebe tarefa e alerta no CRM, e a liderança vê um relatório no CRM.
- **Por quê:** Falha do agente, erro 429 e sistema parado não aparecem no CRM. Para vendas e liderança, outra tela seria mais um lugar para consultar.
- **Por que não diferente:** Uma tela para cada função: contraria a regra de trabalhar só no CRM.
- **Limite ou risco:** O relatório da liderança depende de o tempo de resposta ser gravado no CRM.

## 15. Regras do time

- **O que fiz:** O que não está no CRM não entra na meta. Contato só por canal conectado. Todo lead tem dono e próximo passo. Descarte exige motivo. Ninguém cria planilha paralela.
- **Por quê:** Sem regra combinada, o time tende a voltar para a planilha.
- **Por que não diferente:** Só treinar o time: depende da memória de cada um.
- **Limite ou risco:** A regra só funciona com apoio da liderança e campo obrigatório no sistema.

## Fontes

### Experiência própria

- **Conversão de MQL em SQL subiu de 27% para 64% em 3 meses.** Projeto meu, a partir de ago/2024, com mudanças em ligação, WhatsApp, tempo de resposta e mídia. Limite: Resultado próprio, de um projeto. Como várias mudanças foram juntas, não dá para creditar só à velocidade. [Ashley, BOFU](https://bofu.com.br/ashley)
- **Tempo em prospecção 80% menor, com média de 2,9 dias.** Mesmo projeto, com um gargalo parecido com o deste caso. Limite: Resultado próprio. Não é previsão para este caso. [Ashley, BOFU](https://bofu.com.br/ashley)

### Conversão em reuniões

- **62% dos leads qualificados marcam reunião.** 2.931.118 formulários de empresas de 100 a 2.500 funcionários, de jul/2025 a jun/2026. Limite: Clientes de quem vende agendamento. Conta reunião marcada, não realizada. [Chili Piper](https://www.chilipiper.com/reports/mid-market-conversion-benchmark)
- **62% no cliente típico; 54% somando todos.** 1.220.264 formulários, de jan a set/2026. Qualificado é quem passou na regra e viu a agenda. Limite: Também vende agendamento. [RevenueHero](https://www.revenuehero.io/inbound-benchmark-2026)
- **66,7% com agenda e 30% com retorno manual.** Quase 4 milhões de formulários de 2024. Limite: Os 30% aparecem sem amostra nem método. Serve só como indício. [Chili Piper, 2024](https://www.chilipiper.com/post/form-conversion-rate-benchmark-report)
- **No Brasil, 23% dos leads viram oportunidade; 30% recebem contato em até 10 min.** Pesquisa com empresas brasileiras, edição 2022. Limite: Autodeclarado, com dados de 2021. Oportunidade não é reunião. [Inside Sales Benchmark Brasil](https://20819802.fs1.hubspotusercontent-na1.net/hubfs/20819802/Inside%20Sales%20Benchmark%20Brasil%202022.pdf)

### Enriquecimento em cascata

- **De pouco mais de 40% para mais de 80% de cobertura.** Leads com dados encontrados na OpenAI, usando vários provedores. Limite: Publicado pelo fornecedor, sem amostra nem período. [Clay](https://www.clay.com/customers/openai)
- **Cobertura e acerto são coisas diferentes.** Um provedor com 90% de cobertura e 96% de acerto entrega 87% de dados úteis. Limite: Análise de terceiro, com dados de fora do Brasil. [Automation Jinn](https://www.automationjinn.com/blog/clay-waterfall-enrichment)
- **Começar pelo mais barato custou cerca de 24% menos.** Mesma cobertura, em simulação com 300 leads. Limite: Dados simulados. Usado como ideia, sem copiar código. [GitHub, código aberto](https://github.com/Trav54219/enrichment-waterfall-engine)

### Regras técnicas e legais

- **Espera crescente com sorteio reduz as chamadas repetidas.** Base da nova tentativa depois do erro 429. Limite: O ganho exato depende do volume de cada sistema. [AWS](https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/)
- **Empresa criada por integração não é deduplicada pelo domínio.** Por isso a trava contra duplicidade fica no banco, e não só no CRM. Limite: Vale para o HubSpot e pode mudar. [HubSpot](https://knowledge.hubspot.com/records/deduplication-of-records)
- **WhatsApp exige permissão da pessoa e caminho para atendimento humano.** Base para sempre haver alguém para assumir a conversa. Limite: A política pode mudar. [WhatsApp Business](https://whatsappbusiness.com/policy/)
- **A pessoa pode pedir revisão de decisão automatizada.** Artigo 20 da LGPD. O motivo de cada decisão fica registrado. Limite: Não substitui a análise do jurídico. [Lei 13.709/2018](https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2018/lei/l13709.htm)
