# VTStudio

> Mesa de RPG virtual (Virtual Table Top) em 3D: simples, intuitiva, consistente e moderna.

O **VTStudio** foi criado pelos alunos **Artur Vidal**, **Augusto dos Santos**, **David Marinho** e **Natan Nunes** no curso profissionalizante do **SENAI**, como projeto de conclusão de curso do grupo **Vandata**.

O projeto é uma mesa de RPG virtual (*Virtual Table Top*, ou VTT) em 3D. Os programas existentes para criar VTTs costumam ser complicados e ter funções faltando. O VTStudio quer ser um editor simples e intuitivo, consistente e moderno, que sirva tanto como porta de entrada quanto como um bom lugar para quem já conhece o mundo do RPG.

## Sumário

- [Visão geral](#visão-geral)
- [Tecnologias](#tecnologias)
- [Estrutura do repositório](#estrutura-do-repositório)
- [Como executar](#como-executar)
- [Testes](#testes)
- [Diagrama ER](#diagrama-er)
- [Contribuindo](#contribuindo)
- [Equipe](#equipe)

## Visão geral

O projeto é dividido em três partes:

| Parte | Pasta | Descrição |
|-------|-------|-----------|
| **Aplicativo (cliente)** | `app/` | Editor e mesa 3D feitos na Godot. Tem login, cadastro, projetos, sessões, mensagens e configurações, além do editor com câmera de navegação, miniaturas, mapas e importação de modelos 3D, imagens e GIFs. |
| **API** | `api/` | Back-end em Laravel. Cuida da autenticação (e-mail/senha e Google), dos tokens de acesso e de atualização (*refresh*) e dos feedbacks dos usuários. |
| **Site** | `web/react-vtstudio/` | Site de apresentação em React, com as páginas Home, Download, Sobre e VTStudio. |

## Tecnologias

- **Cliente:** [Godot Engine](https://godotengine.org/) 4.x (GDScript, renderer Forward+)
- **API:** PHP 8.2+, [Laravel](https://laravel.com/) 12, Laravel Sanctum, Laravel Socialite (login com Google) e MySQL
- **Site:** [React](https://react.dev/) 19, React Router e [Vite](https://vite.dev/)
- **Banco de dados:** MySQL. O diagrama está no [DrawSQL](https://drawsql.app/teams/artur-vidal/diagrams/vtstudio)

## Estrutura do repositório

```
vtstudio/
├── .github/        # Templates de issue e de pull request
├── api/            # API Laravel
├── app/            # Cliente em Godot (editor 3D)
│   ├── addons/     # Plugins da Godot
│   ├── assets/     # Imagens, ícones e fontes
│   ├── editor/     # Editor 3D: câmera, objetos, miniaturas, loaders e outlines
│   ├── front-end/  # Telas e componentes de interface
│   └── globals/    # Autoloads (API, configurações, estado, troca de cena)
├── docs/db/        # Script SQL e imagem do Diagrama ER
└── web/            # Site em React + Vite
```

## Como executar

### Pré-requisitos

- [Git](https://git-scm.com/)
- [PHP](https://www.php.net/) 8.2+ e [Composer](https://getcomposer.org/)
- MySQL
- [Node.js](https://nodejs.org/) e npm
- [Godot](https://godotengine.org/download) 4.x

```bash
git clone https://github.com/artur-vidal/vtstudio.git
cd vtstudio
```

### 1. API (Laravel)

```bash
cd api
composer install
cp .env.example .env
php artisan key:generate
```

Edite o `.env` com os dados do seu banco (`DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`). Para o login com Google, preencha também `GOOGLE_CLIENT_ID`, `GOOGLE_SECRET` e `GOOGLE_REDIRECT_URI`. Depois crie o banco e rode as migrations:

```bash
php artisan migrate
php artisan serve --port=8500
```

Os tempos de vida dos tokens são configurados no `.env`:

| Variável | Descrição | Padrão |
|----------|-----------|--------|
| `ACCESS_LIFETIME` | Duração do token de acesso, em minutos | `10` |
| `REFRESH_LIFETIME` | Duração do token de atualização, em dias | `30` |
| `GODOT_REDIRECT` | URL de redirecionamento para o cliente Godot após o login com Google | `APP_URL` |
| `GODOT_TTL` | Tempo de vida do código de troca com o cliente, em segundos | `120` |

#### Rotas principais

| Método | Rota | Descrição |
|--------|------|-----------|
| `POST` | `/api/auth/register` | Cadastro de usuário |
| `POST` | `/api/auth/login` | Login |
| `POST` | `/api/auth/refresh` | Renova o token de acesso |
| `POST` | `/api/auth/logout` | Encerra a sessão |
| `GET` | `/api/me` | Dados do usuário autenticado |
| `GET` / `POST` | `/api/feedbacks` | Lista e envia feedbacks |
| `GET` | `/auth/google/redirect` | Inicia o login com Google |

### 2. Aplicativo (Godot)

1. Abra a Godot e importe o projeto pela pasta `app/` (arquivo `project.godot`).
2. Confira em `app/globals/config.gd` se o endereço da API está certo. O padrão é `http://localhost:8500`.
3. Com a API rodando, execute o projeto (`F5`).

### 3. Site (React)

```bash
cd web/react-vtstudio
npm install
npm run dev
```

Para gerar a versão de produção, use `npm run build`.

## Testes

Os testes da API (autenticação e feedbacks) ficam em `api/tests`:

```bash
cd api
composer test
```

Para checar o estilo do código (PSR-12), use `composer sniff`.

## Diagrama ER

Para o Diagrama Entidade-Relacionamento do banco de dados, migramos para a plataforma **DrawSQL** durante o desenvolvimento. Ela mostra o diagrama de forma síncrona, o que facilita a edição e a consulta.

👉 O diagrama está disponível [aqui](https://drawsql.app/teams/artur-vidal/diagrams/vtstudio).

Uma cópia do script SQL e da imagem do diagrama está em [`docs/db/`](docs/db).

## Contribuindo

Contribuições são bem-vindas! Antes de abrir um *pull request*:

1. Crie uma branch a partir da principal (por exemplo, `feature/minha-funcionalidade` ou `fix/meu-bug`).
2. Teste e revise o seu código.
3. Abra o PR usando o [template](.github/pull_request_template.md) do projeto.

Para reportar bugs ou sugerir funcionalidades, abra uma *issue* usando os modelos disponíveis em `.github/ISSUE_TEMPLATE`.

## Equipe

Projeto desenvolvido pelo grupo **Vandata**, do curso profissionalizante do **SENAI**:

- [Artur Vidal](https://github.com/artur-vidal)
- [Augusto dos Santos](https://github.com/augustodsantana)
- [David Marinho](https://github.com/Davidee08s)
- [Natan Nunes](https://github.com/NatanNunesLima)
