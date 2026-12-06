# Migração ELDRA — Source of Mana

Base independente. Não alterar o ELDRA original. Contratos copiados de pgeovanny/eldra-mmo (ver docs/eldra-legacy). O catálogo legado é histórico e não deve ser distribuído como loot ativo.

## Etapas
1. Tradução pt_BR por gettext, chaves internas intactas. Completar diálogos, descrições, dados, mensagens e testar interface.
2. Adaptador de progressão: Experience.gd / ActorStats.AddExperience / Formula.ApplyXp, com saves versionados, curva, teto de conteúdo e XP por faixa.
3. Inventário: Item.gd / ItemCell / ActorInventory / SQL; IDs individuais, pureza, qualidade, seed, rolls persistidos, refinamento, Ecos e conjuntos; não confundir células empilháveis com instâncias de equipamentos.
4. Atributos, resistências, habilidades, classes, doutrinas e auto-caça: resolução no servidor local/autoridade, nunca no HUD. Reutilizar animações, mapa e sistema de entrada do Godot.
5. Familiares, poções automáticas, forja e baús de chefes: materiais de mapa e equipamentos de chefes mundiais. Definir tabelas antes de ativar.
6. Validar economia, persistência, interface e desempenho; depois multiplayer.

EldraRules.gd é o primeiro port isolado de fórmulas, não altera o balanceamento nativo. Teste headless em sources/eldra/tests/RulesTest.gd. Não há migração de personagens/saves nem integração dos itens ainda.
