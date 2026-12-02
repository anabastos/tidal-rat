# tidal-rat

Cópia interna e auto-contida do **tidal-dl-ng** — o CLI que o [crate-rat](https://github.com/anabastos/crate-rat)
chama pra baixar playlists do Tidal (`tidal-dl-ng dl <link>`).

Existe por um motivo simples: o projeto original (`exislow/tidal-dl-ng`) **saiu do GitHub e do PyPI
em julho/2026**, então `pip install tidal-dl-ng` não funciona mais. Este repo guarda uma cópia que
não depende de ninguém estar no ar, e um comando de instalação que funciona pra qualquer pessoa.

- Base: fork [Radexito/tidal-dl-ng-For-DJ](https://github.com/Radexito/tidal-dl-ng-For-DJ) (commit `30f00f2`)
- Versão: **0.32.1**
- Licença: **AGPL-3.0** (ver `LICENSE`) — provenance e como atualizar em [UPSTREAM.md](UPSTREAM.md)

## Instalar

Precisa de Python 3.12/3.13 e [uv](https://docs.astral.sh/uv/) (ou `pipx`).

```bash
uv tool install "git+https://github.com/anabastos/tidal-rat"
# ou
pipx install "tidal-dl-ng-for-dj @ git+https://github.com/anabastos/tidal-rat"
```

Atalho (faz isso e confere no fim):

```bash
curl -fsSL https://raw.githubusercontent.com/anabastos/tidal-rat/main/install.sh | bash
```

Rodando a partir de um clone local:

```bash
git clone https://github.com/anabastos/tidal-rat
cd tidal-rat
uv tool install .
```

## Usar

```bash
tdn                  # ou: tidal-dl-ng
tdn dl "https://tidal.com/browse/track/<id>"
tdn dl "https://tidal.com/browse/playlist/<id>"
tdn cfg download_base_path ~/Music/tidal
tdn cfg format_track "{artist_name} - {track_title}{track_explicit}"
tdn cfg extract_flac False
```

No **primeiro uso** ele pede login: imprime um link `https://link.tidal.com/XXXXX` e um código,
válido por ~5 minutos. Autorize com a conta Tidal (precisa de assinatura) — o token fica salvo e não
pede de novo.

Os três `cfg` acima são exatamente os que o Crate Rat aplica antes de baixar, então é assim que ele
espera encontrar o binário no PATH.

## Atualizar

```bash
git fetch upstream && git merge upstream/main   # ver UPSTREAM.md
uv tool install --force .
```

## Créditos e escopo

O código não é nosso: é o tidal-dl-ng (AGPL-3.0), mantido por exislow e continuado no fork
Radexito/FunWarry. Este repo só garante disponibilidade interna e um instalador que funciona.
Uso pessoal, com a sua própria conta e assinatura do Tidal.
