# ClientAction ConfigMarcador

Aspeto de um marcador do mapa. O desenho vai no próprio endereço da imagem, para funcionar sem internet.

Propriedades: Function=true

## Parâmetros e variáveis
- InputParameter **Titulo**: Text — Texto do marcador para leitores de ecrã.
- InputParameter **Cor**: Text — Cor em hexadecimal, sem o cardinal.
- InputParameter **ComVisto**: Boolean — Desenha um visto em vez de um ponto.
- OutputParameter **Config**: OptionalMarkerConfigs

## Fluxo
#2 ATRIBUI [Desenhar marcador]
    Config.IconURL = "data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='26' height='36' viewBox='0 0 26 36'%3E%3Cpath d='M13 1C6.4 1 1 6.4 1 13c0 8.8 12 22 12 22s12-13.2 12-22C25 6.4 19.6 1 13 1z' stroke='white' stroke-width='1.5' fill='%23" + Cor + "'/%3E" + If(ComVisto,     "%3Cpath d='M7.5 13.5l4 4 7.5-8' fill='none' stroke='white' stroke-width='3'/%3E",     "%3Ccircle cx='13' cy='13' r='5' fill='white'/%3E") + "%3C/svg%3E"
    Config.IconSize.Width = 26
    Config.IconSize.Height = 36
    Config.Title = Titulo
#3 FIM
