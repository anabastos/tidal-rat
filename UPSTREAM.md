# Proveniência e atualização

Este repo é uma **cópia vendorizada** (um snapshot do código dentro do nosso Git), não um fork
nativo do GitHub — a "fork network" do upstream foi desfeita quando o repo original saiu do ar.

## De onde veio

| Campo | Valor |
|---|---|
| Projeto original | `exislow/tidal-dl-ng` — **removido do GitHub e do PyPI em jul/2026** |
| Fork de origem | `Radexito/tidal-dl-ng-For-DJ` (mesmo código, mantido depois que o upstream sumiu) |
| Commit copiado | `30f00f2b733083d9f404367faaad02b40d6fce46` |
| Versão | `0.32.1` |
| Licença | AGPL-3.0-only (`LICENSE` preservado, sem alterações) |
| Nome do pacote | `tidal-dl-ng-for-dj` (mantido intacto — `pyproject.toml` não foi editado) |

O único arquivo nosso é este, o `README.md` da raiz e o `install.sh`. O `README.md` original ficou
como `README.upstream.md`. O código em `tidal_dl_ng/` está como veio.

## Atualizar

```bash
# uma vez: registrar o fork de origem como remote
git remote add upstream https://github.com/Radexito/tidal-dl-ng-For-DJ.git   # ou o fork que estiver ativo

git fetch upstream
git merge upstream/main          # se der conflito, resolver mantendo o codigo do upstream
uv tool install --force .        # reinstala o binario com o codigo novo
```

Se o fork Radexito também sumir: procurar outro fork ativo do tidal-dl-ng, atualizar o remote acima,
e repetir. O importante é manter o pacote instalável por `uv tool install .` — é disso que o
`install.sh` depende.

## O que o Crate Rat espera

O binário precisa se chamar **`tidal-dl-ng`** e aceitar `cfg <chave> <valor>` e `dl <url>`. Os
scripts de console em `pyproject.toml` (`tidal-dl-ng`, `tdn`, `tdng`, `tidal-dl-ng-gui`) já cobrem
isso — não renomeie.

## Nota de licença

AGPL-3.0: se algum dia isso virar serviço de rede público, o código-fonte (inclusive modificações)
precisa continuar disponível para quem usa o serviço. Distribuir este repo já cumpre a parte de
código; só não esconda alterações.
