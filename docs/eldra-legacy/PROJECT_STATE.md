# Eldra — estado e critérios de aceite
Atualizado em 2026-12-05. Base atual: 5f6fcc9dda91d5a51c1c6aa35b748623f49f53a5 (0.9).
## Prioridade exclusiva
Redesenhar um único herói: Guardião. Árvores aprovadas pelo usuário; preservar cenário, NPCs, monstros e mecânicas até aprovação do personagem.
## Direção artística
MMORPG 2.5D com perspectiva 3/4, pixel art detalhada ou sprite raster estilizado com contorno definido, silhueta expressiva, cabelo e armadura bem trabalhados, espada e escudo proporcionais. Referência visual: segunda captura de tela fornecida pelo usuário em 05/12/2026. Não copiar assets proprietários. Não retornar para LPC genérico, desenho vetorial procedural simplificado ou bonecos RPG Maker: as versões 0.7–0.9 foram rejeitadas.
## Aceite
- Inspecionar sprite real e licença para uso comercial antes de integrar.
- Idle, caminhada e ataque em quatro direções; preservar lógica, colisões, pivô dos pés, equipamentos e retrato.
- Validar visual em captura do jogo executado, com escala normal e zoom; confirmar console sem erros.
- Confirmar deployment e commit no ambiente publicado. Não declarar conclusão antes de cumprir os critérios e obter aprovação visual do usuário.
## Acesso
GitHub: pgeovanny/eldra-mmo, main. URL histórica: https://eldra-mmo.vercel.app/. A integração Vercel desta conversa não tem acesso à equipe geovanny8-6963s-projects; não confundir com outra equipe. Não substituir o projeto por outro.

## Atualização — Guardião 1.5 HD (05/12/2026)
O usuário aprovou a direção artística anime do Guardião 1.4 ("É isso"), solicitando acabamento superior. Preservar identidade: cabelo castanho espetado, armadura azul e prata, ornamentos dourados, espada, escudo e capa. Não voltar a Flare, LPC ou desenho procedural. A versão 1.5 usa a mesma ilustração original, recortada em 16 poses com quadros de 208×160 e pivô (104,146), em assets/guardian-anime-hq.js. Comparação com 64 px no arsenal (I). Commit da implementação 40199936dde20f32808d46935e5f9ff4e0ff56f2, status Vercel success. Atlas inspecionado, transferência verificada por checksum. Validação visual da versão publicada ainda pendente; equipamento fixo e apenas duas poses de caminhada e uma de golpe por direção. Próximo passo após aprovação HD: ampliar animações, sem alterar a identidade artística nem o cenário.

## Atualização 1.7 — Códice de Auren (05/12/2026)
Usuário aprovou a direção visual das duas classes e decidiu manter somente duas por enquanto. Nomes novos: Vanguarda (guardian, espada/escudo) e Runomante (arcanist, cajado). Prioridade Vanguarda, depois Runomante, itens e monstros. Códice [H] implementado em assets/vanguard-skills.js e index.html: 4 passivas, 8 técnicas, 5 graus, ponto por nível, reset gratuito, 6 atalhos Q/R/F/Z/X/V, Ímpeto e Ressonância de 3 básicos acertados (+25% na próxima técnica ofensiva que acertar), recargas independentes, prévias de todos os efeitos sem dano/XP. Dados locais; não multiplayer. 12 ícones SVG e VFX canvas originais, sprites HD aprovados preservados; não são novas animações completas de personagem. Runomante mantém combate legado até etapa própria. Commit a2d46cbb9739148eb9c8aa9a78cc2a4c8c6dd82a Vercel success; sintaxe, testes em DOM/Canvas simulado de bloqueios, recarga, ressonância e VFX confirmados. Navegador publicado não inspecionado (DNS indisponível). Próximo: validar visual/combate, balancear XP, técnicas e ícones antes de expandir.

## Lote 2.6 — rascunho de integração (não publicado)
HUD acima dos heróis: nome provisório da classe (campo p.name reservado), nível, HP segmentado, Ímpeto real da Vanguarda ou Mana real provisória do Runomante. Base de atributos em actor-status.js, ainda sem equipamentos conectados. Mana legado: 10/20 por técnica, 8/s, temporário. Animações e perseguição mais rápidas, preservando recargas individuais e tempos mecânicos de recuperação da 2.5. A próxima etapa são itens; interface/Códice e ícones ainda pendentes. Não avançar main até autorização de publicação.

## Lote 2.7 (rascunho, sem deploy)
Controles manuais: WASD/setas, clique no terreno com caminho, clique em inimigo para selecionar, aproximar e atacar, teclas/slots de técnicas com aviso e fila curta. W reservado ao movimento. Códice seleciona pela ficha inteira, reinicia a animação, informa dano fixo/custo/recarga/alcance/alvos/efeito. Sem escala por nível ou grau durante teste; passivas fixas quando aprendidas, crítico e Ressonância mantidos. Interface parcialmente harmonizada em verde/bronze; novos desenhos dos ícones ainda pendentes. Aguardar autorização para mover main.

Lote 2.7: refinamento dos ícones nativos, menos estrelas e fundo verde/bronze, investida com bota desenhada, crítico com silhueta distinta. Rastros de vento/poeira por deslocamento real, salto e investida; máximo de 72 partículas, sem alteração mecânica. Sem deploy.

## Lote 2.8 — táticas e sinergias (não publicado)
Modo recomendado adaptativo, ondas/chefe/sobrevivência, sequência personalizada reordenável, estimativa teórica 30 s. Quatro sinergias por alvo atingido, janela 4 s, bônus de 15–20%, efeito também manual. Sem mudança dos slots ou valores base, sem deploy. Validação em navegador pendente.

Recomendação por busca local de reordenações, benchmark teórico de 30 s com custo e recuperação preservados; estratégia defensiva não é avaliada por dano. Intervalo afeta apenas ciclo personalizado, modo recomendado contínuo. Não é prova de ótimo global.

Lote 2.8: atributos conectados à Vanguarda (base sem escala por nível); laboratório visual/real 60s, relatório DPS efetivo, histórico 12, 3 builds locais, aviso de sinergia, esquiva Shift, antecipação inimiga, recuo, clarão, micro hitstop e shake. Persistência local de ouro, poções, missão. Equipamentos e servidor ainda não implementados. Sem deploy.

## Lote 2.9 (rascunho, sem deploy)
Esquiva universal Shift e clique, slot próprio com máscara e segundos restantes, 3 s de recarga compartilhada entre classes, colisão e 0,22 s de evasão; laboratório restaura recarga anterior na saída. Especificação de equipamentos em docs/EQUIPMENT_DESIGN.md. Catálogo, arte modular, inventário e monetização ainda são propostas, não implementados.

Lote 2.9: especificação de equipamentos v0.2 inclui asas universais, famílias Brasa/Raiz/Fluxo/Vento, 16 definições de catálogo e cinco contratos de efeitos futuros. Catálogo JSON validado estruturalmente, não carregado pelo jogo. Arte e inventário pendentes; nenhuma venda ou deploy.

Lote 2.9: provador de Varda (I) com arte raster frontal recortada da folha aprovada, estado inicial sem equipamentos, 4 peças independentes e prévia de refinamento +0–12 por cor/efeito. Efeito de ganho de nível no mundo. Não é renderer modular de combate, não muda atributos/inventário, atlas de base com 4 direções ainda pendente. Sem deploy.

Lote 2.9: primeiro conjunto funcional, 22 recortes raster, 4 direções e poses articuladas; sem equipamentos por padrão, peça individual aplicando atributos, refinamento por peça no mundo, prévia rotativa, estado persistido e arena isolada. Sem monetização/refinamento mecânico. Validar animações visualmente.

## Lote 2.10 (rascunho)
Rig raster de Varda reconstruído com máscaras de torso/braço por direção, juntas de ombros, ancoragem comum arma/escudo, cabeça vinculada ao tronco, 16 fases, passada por distância real, direção pelo movimento efetivo e orientação de cast. Asas maiores em duas metades com raízes e perspectiva; sombra de chão, salto e esquiva, prévias sincronizadas. Renderizador testado em Chromium local com atlas real; integração ainda não testada em produção. Stats/refinamento/persistência preservados. Sem novo deploy.

Lote 2.10: coreografia por técnica e golpe básico, fases ligadas aos timings de impacto, 24 amostras, poses de ataque com/sem peças, corte independente restaurado, energia quando desarmado, Bastião visível, prévia do códice sincronizada. Auto usa cobertura geométrica estimada, ameaça, idade da técnica, sinergias por alvo, plano curto e reserva de suprema limitada. Sem mudanças de dano/cooldown. Sem deploy; integração visual completa pendente.

Simulação determinística do seletor automático em 120 s, alvo persistente e grupo: oito técnicas exercitadas, sinergias e recarga/recursos respeitados. Suprema reserva temporariamente quando está pronta há tempo e o encontro justifica; prioridades defensivas e sinergias não bloqueadas. Não é teste de combate completo no navegador.

## Lote 2.11 (não publicado)
Arena de farm: 5/10/20 brotos em ondas e fluxo contínuo com teto 20, separação espacial, fragmentos de teste sem economia real, coleta magnética, contador de abates e métricas por técnica/tempo/ondas. Esquiva identificada na barra. Hitstop forte discretamente maior. Sem deploy.

2.11: corrigido mapa lateral de torso independente das asas/cabeça, perspectiva do escudo, lado anatômico da arma, ordem de profundidade, asas maiores, pernas com joelho articulado e pé de contato, 32 amostras, orientação por deslocamento com histerese e direção exata no cast; auto usa investida na aproximação, aglomerados e esquiva defensiva. Não houve validação artística integrada nem deploy.

2.11: sockets reais de mão/escudo exportados do quadro animado para emissão de efeitos durante cast e prévia, nome de broto só no alvo selecionado para evitar poluição; comparação de DPS só em cenário/equipamentos equivalentes. Sem deploy. Revisão visual em navegador permanece pendente.

## Lote 2.12 (rascunho)
Correção da roupa base e ancoragem dos ombros, passada com fase de apoio e retorno, bota sem rotação para dentro. Bastião Astral com casca azul/dourada persistente, expansão e reação ao bloquear, pose reforçada. Recuo e clarão visual do herói em dano recebido, squash e flash de monstros. Laboratório exclusivamente de brotos (fluxo contínuo padrão e ondas), sem pet/chefes/alvos fixos. Sem deploy; validação artística pendente.

2.12: perfil lateral usa botas apontadas para a direção do movimento; sombra de contato do pé; removida emissão duplicada do Bastião; fluxo contínuo inicia com 20 brotos. Testes de render simulado e controlador de fluxo. Sem deploy.

2.12 revisão: alvos de área limitados, seleção com pontuação pré-calculada, bloqueios fracos por referência, reset do automático completo, deslocamentos respeitam ações, economia de gravações a cada golpe, testes com mudança de build marcados e excluídos das comparações, HUD sem cópia profunda a cada frame. Sem alteração de monetização ou servidor.

2.12 revisão de performance: cache das amostras de fragmentos por sprite, consolidação de números de dano recebido/bloqueado, HUD de esquiva com atualização por alteração, texto de término preservado, gravação em ganho de nível. Checklist comercial: persistência local é adulterável, não há multiplayer autoritativo, economia e monetização ainda não são lançáveis; não definir preços nem vender poder antes de testes de progressão e backend.

## Lote 2.13 (rascunho)
Circuito padrão de 6 núcleos de 4 brotos, 24 simultâneos; aggro local e retorno, renascimento independente após 5,5 s e fora da proximidade do jogador, com exceção de campo vazio. Arena ampliada, caminhos, sombras das colunas e minimapa de área inteira. Fluxo e ondas mantidos. Sem deploy.

2.13: recortes de pernas neutralizados por linha de pixels, botas de perfil orientadas e calcanhar traseiro separado, passada em profundidade frente/costas, sombra de apoio e cadência por deslocamento, interface periférica compacta inspirada na organização da referência (sem reproduzir assets). Limitação: rig ainda derivado de arte frontal, não atlas desenhado quadro a quadro. Sem deploy.

2.13: áudio sintetizado por técnica e impacto, desbloqueio por gesto, preferências locais de volume/partículas de movimento/sombras de atores/shake, modo visão limpa reversível, indicadores de Bastião/Ressonância/Esquiva. Sem alterar regras de combate.

2.13: amplitude gradual de corrida, fase por distância (sem avançar durante salto/investida), socket real da ponta da espada e rastro por refinamento, áudio de coleta, culling e transparência de pilares, redução de efeitos de morte e ambiente, escolha evita perseguir retornos excessivamente. Validação Chromium local não concluída; sem garantia de aprovação artística. Sem alteração de dano/recargas.
