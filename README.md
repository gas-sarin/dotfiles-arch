# dotfiles-arch: Lornowo shell

Interface do Linux no Moto G06 (Hyprland em chroot Arch). O sistema fica em
[hypr-moto](https://github.com/gas-sarin/hypr-moto).

Ponto de partida copiado de `dotfiles-termux` (mango). Os scripts `tx-*` e a barra
do Quickshell **ainda não foram adaptados** ao Hyprland.

## Plano
1. `mmsg` de compatibilidade (traduz para `hyprctl`), para a barra subir sem mudar o QML
2. Trocar o que depende de Android/Termux (clipboard, lanterna, vibração, caminhos)
3. Painéis de Wi-Fi, energia e Bluetooth, tendo o Noctalia v4 (MIT) como referência

Código trazido do Noctalia deve manter o aviso de licença MIT dele.
