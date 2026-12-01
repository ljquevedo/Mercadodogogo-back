# 🛒 Mercado do Gogó — API (back-end) com MySQL local

API do Mercado do Gogó (Trabalho #2 · Programação Full Stack · UniSenac Pelotas):
Express + Prisma + **MySQL local** + Zod + Multer + Cloudinary.

O front (React + TanStack Table) está em https://github.com/ljquevedo/MercadodoGogo_front

| Pasta | Conteúdo |
|---|---|
| `api/` | código da API (rotas, Prisma, upload de imagens) |
| `database/` | script `mercado_do_gogo_mysql.sql` para o MySQL Workbench |

## 1. Pré-requisitos
- **Node.js 20+** — https://nodejs.org
- **MySQL Server 8** rodando (pode ser o do MySQL Installer, XAMPP ou Laragon), com usuário e senha que você sabe.

## 2. Configurar o `.env`
Na pasta `api`, copie `exemplo.env` para `.env` e ajuste:
```
DATABASE_URL="mysql://root:SUA_SENHA@localhost:3306/mercado_gogo"
DATABASE_USER="root"
DATABASE_PASSWORD="SUA_SENHA"
DATABASE_NAME="mercado_gogo"
DATABASE_HOST="localhost"
DATABASE_PORT=3306
CLOUDINARY_CLOUD_NAME / CLOUDINARY_API_KEY / CLOUDINARY_API_SECRET  (suas chaves)
```
A senha aparece **duas vezes** (na `DATABASE_URL` e em `DATABASE_PASSWORD`).

## 3. Criar o banco (escolha UM caminho)

**Caminho A — pelo Prisma (recomendado, igual à aula):**
```bash
cd api
npm install
npx prisma migrate dev      # cria o banco mercado_gogo e as tabelas
npm run seed                # 30 produtos + envia as fotos ao Cloudinary
```

**Caminho B — pelo MySQL Workbench:**
1. Abra `database/mercado_do_gogo_mysql.sql` no Workbench (File → Open SQL Script).
2. Execute tudo (raio ⚡). Cria o banco `mercado_gogo`, as tabelas e os 30 produtos.
3. No terminal:
```bash
cd api
npm install
npx prisma generate
npm run fotos               # envia as 30 fotos ao Cloudinary
```

## 4. Rodar
Terminal 1:
```bash
cd api
npm run dev                 # http://localhost:3000
```
Terminal 2 (pasta `front` do repositório MercadodoGogo_front):
```bash
cd front
npm install
npm run dev                 # http://localhost:5173
```
Abra **http://localhost:5173** no navegador.

## Problemas comuns
- **"Access denied for user 'root'"** — senha errada no `.env` (confira os dois lugares).
- **"Can't reach database server" / ECONNREFUSED** — o MySQL não está ligado (Serviços do Windows → MySQL80 → Iniciar, ou Start no XAMPP).
- **Produtos sem foto** — o `npm run fotos`/`seed` não conseguiu enviar ao Cloudinary: confira as 3 chaves.
