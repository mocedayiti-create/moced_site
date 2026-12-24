MOCED — VERSION AVEC ENREGISTREMENT DANS CLOUDFLARE D1

IMPORTANT: Les inscriptions seront réellement stockées après configuration D1 et Cloudflare Access.

1) Cloudflare Dashboard > Workers & Pages > D1 SQL Database: crée une base moced-members.
2) Ouvre la base > Console SQL et exécute tout le contenu de schema.sql.
3) Projet Pages MOCED > Settings > Functions > D1 database bindings: ajoute Variable name DB et sélectionne moced-members.
4) Settings > Variables and Secrets: ajoute ADMIN_EMAIL = kenol77charles@gmail.com.
5) Cloudflare Zero Trust > Access > Applications: protège /admin/* et /api/admin/*.
   Policy Allow: uniquement kenol77charles@gmail.com. Active One-time PIN.
6) Mete sa ki nan ZIP la nan rasin GitHub moced_ayiti (pa mete ZIP la menm): index.html, inscription.html, logo-moced.png, functions/, admin/, schema.sql.
7) Commit/push GitHub; Cloudflare Pages ap deplwaye otomatikman.
8) Apre deplwaman, teste yon enskripsyon epi vizite /admin/.

Sekirite:
- Pa mete modpas nan HTML oswa GitHub.
- API admin lan verifye imèl Cloudflare Access la.
- Fòm sa a sove chan tèks yo sèlman; foto pa transfere.
- Done manm yo se enfòmasyon pèsonèl; limite aksè epi mete avi vi prive sou sit la.
