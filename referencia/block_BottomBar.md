# Block BottomBar

A bottom bar that should be used when the application has 5 or less top level screens.
To use it, drag this Block to the Bottom bar placeholder.

Propriedades: OnReady=OnReady

## Parâmetros e variáveis
- InputParameter **ActiveItem**: Integer = -1 — Index of the Current Active Item.  The index starts on 0.

## Ações

### ScreenAction OnReady
#2 CHAMA SetBottomBarActiveElement = SetBottomBarActiveElement(ActiveItem: ActiveItem)
#3 FIM

## Árvore de widgets
- Container {Style="bottom-bar-wrapper"}
  - Container {Style="bottom-bar ph"}
    - Link
        ⚡OnClick → Pesquisar()
      - Block BottomBarItem
        - Placeholder #Icon
          - Icon {Icon=search; IconSize=NRWidgets.IconSize.FontSize}
              @title = Traduzir("Pesquisar")
        - Placeholder #Text
          - Text "Pesquisar"
    - Link
        ⚡OnClick → Favoritos()
      - Block BottomBarItem
        - Placeholder #Icon
          - Icon {Icon=heart; IconSize=NRWidgets.IconSize.FontSize}
              @title = Traduzir("Favoritos")
        - Placeholder #Text
          - Text "Favoritos"
    - Link
        ⚡OnClick → Informacao()
      - Block BottomBarItem
        - Placeholder #Icon
          - Icon {Icon=info; IconSize=NRWidgets.IconSize.FontSize}
              @title = Traduzir("Informação")
        - Placeholder #Text
          - Text "Informação"
