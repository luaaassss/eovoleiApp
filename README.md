# E o vôlei?

App web (PWA-ready, mobile-first) para tirar a galera da inércia digital com vôlei: treinos de Quadra e Areia, metas fora da tela, meta semanal, calendário, placar, mapa de locais de jogo e o mascote Hugo.

Este pacote é um **site estático de arquivo único** (`index.html`): todas as artes (SVG do logo, botões, balão e topos, e as imagens do Hugo) estão embutidas. Não precisa de build nem de `npm install`.

## Rodar localmente

Abra `index.html` no navegador, ou sirva a pasta:

```bash
npx serve .
```

## Deploy na Vercel

1. Suba esta pasta para um repositório no GitHub.
2. Na Vercel: **Add New → Project**, importe o repositório.
3. Framework Preset: **Other**. Build Command: vazio. Output Directory: `.` (raiz).
4. **Deploy**.

Pela CLI: `npx vercel --prod` dentro da pasta.

## Mapa (OpenStreetMap)

- Tiles de mapa: OpenStreetMap (`tile.openstreetmap.org`). Não exige chave nem token.
- Visão de satélite: Esri World Imagery. Também sem chave.
- Busca de endereço: Nominatim (OpenStreetMap).
- As URLs ficam no objeto `MAP` no código (procure por `const MAP=`). Para produção com muito tráfego, use um provedor de tiles próprio (MapTiler, Stadia, etc.) e troque as URLs ali. As políticas de uso do OSM pedem atribuição (já exibida) e uso moderado.
- Se os tiles não carregarem, o app cai automaticamente num mapa ilustrativo (placeholder).

## Painel do operador

O painel de customização (posição, tamanho, cor, fontes, textos) fica oculto para o usuário.
Para abrir, acrescente `#operador` ao final do endereço do site, por exemplo `https://seu-site.vercel.app/#operador`, e use a engrenagem que aparece.

- As configurações ficam salvas no navegador (`localStorage`).
- No painel, o JSON da configuração pode ser copiado e colado para levar os ajustes a outro aparelho.
- Para tornar um ajuste o padrão de todos os usuários, copie o JSON e coloque no código como valor inicial de `cfg` (procure `let cfg=store.get('eov-cfg',{})` e troque `{}` pelo JSON).

## Dados do usuário

Hoje tudo é salvo localmente no navegador: contadores das metas (zeram todo dia), semana, calendário, placar, alfinetes do mapa e configuração. Ainda não há login nem banco de dados.

## Supabase (próximo passo, opcional)

`supabase/schema.sql` traz a tabela de locais do mapa com políticas RLS, pronta para quando os alfinetes forem compartilhados entre usuários. O `.env.example` lista as variáveis que serão necessárias. Use apenas a chave **anon** no front-end; nunca coloque a chave `service_role`.

## Estrutura

```
index.html            app completo
vercel.json           configuração de deploy estático
.env.example          variáveis (futuro Supabase)
supabase/schema.sql   tabela de locais + RLS
```
