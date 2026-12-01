# 🛒 MegaLoja Online - Click & Collect (MVP)

Monorepo da solução Click & Collect da MegaLoja Online, desenvolvida para a
disciplina de Fundamentos de Engenharia de Software da Universidade La Salle.

O MVP reúne:

- aplicativo Flutter Web/Android para o cliente;
- painel Flutter Web/Android para operações da loja;
- API REST em Node.js/Express;
- persistência em Firebase Firestore;
- autenticação administrativa com Firebase Authentication;
- documentação OpenAPI/Swagger e ADRs arquiteturais.

---

## 📐 Visão Geral da Arquitetura

O projeto utiliza módulos desacoplados organizados em um monorepo:

```text
click_collect/
├── apps/
│   ├── web_app/         # Loja virtual em Flutter
│   ├── front_adm/       # Painel administrativo em Flutter
│   └── backend/         # API Node.js/Express e scripts Firebase
├── docs/                # ADRs e documentação arquitetural
└── README.md            # Visão geral e execução
```

---

## 🛠️ Tecnologias Utilizadas

* **Frontend:** Flutter, `go_router`, `get_it`, HTTP e Material.
* **Backend:** Node.js ESM e Express.
* **Dados:** Firebase Firestore e Firebase Admin SDK.
* **Autenticação:** Firebase Authentication e perfis administrativos no
  Firestore.
* **API:** JSON, Zod, OpenAPI/Swagger e HTTP Status Codes.
* **Shared:** packages locais de design system e convenções de arquitetura
  replicadas entre os dois apps.

---

## 🗄️ Persistência

A persistência ativa é o Firebase Firestore. Os principais dados são armazenados
nas coleções `stores`, `products`, `orders` e `users`; o estoque por loja fica
na subcoleção `stores/{storeId}/stock`.

A criação de pedido usa uma transação para verificar loja ativa e estoque,
reservar uma unidade e criar o documento do pedido de forma conjunta.

---

## 📡 Endpoints da API REST (Backend)

### **Cliente / Checkout**
| Método | Endpoint | Descrição |
| :--- | :--- | :--- |
| `GET` | `/api/stores` | Lista lojas; aceita filtros de CEP e produto. |
| `POST` | `/api/orders` | Cria pedido, reserva estoque e gera PIN/token. |
| `GET` | `/api/orders` | Lista pedidos existentes. |
| `GET` | `/api/products` | Lista os produtos. |
| `GET` | `/api/products/{id}` | Consulta um produto. |
| `POST` | `/api/products` | Cria um produto. |
| `PUT` | `/api/products/{id}` | Atualiza um produto. |
| `DELETE` | `/api/products/{id}` | Exclui um produto. |

Os endpoints podem ser chamados pela raiz ou pelo prefixo `/click-collect`.
`GET /health` verifica a disponibilidade da API.

> **Atente para segurança:** rotas como produtos e pedidos não estão completas
> quanto à autorização. Antes de publicar, proteja operações administrativas
> conforme o perfil `admin` já definido pela API.

A documentação interativa Swagger UI fica disponível em `http://localhost:3000/api-docs`, e a especificação OpenAPI em `http://localhost:3000/api-docs.json`.

---

## 🚀 Como Executar o Projeto Localmente

### **Pré-requisitos**
* [Node.js](https://nodejs.org/) (v18 ou superior)
* [Flutter SDK](https://docs.flutter.dev/get-started/install) compatível com Dart 3.13.7

---

### **1. Executando o Backend (Node.js + Firebase)**

```bash
# Acesse a pasta do servidor
cd apps/backend

# Instale as dependências
npm install

# Rode a API
npm run dev
```
> O servidor estará rodando em: `http://localhost:3000`

Para popular o Firestore com dados demonstrativos, configure credenciais ADC
no `.env` do backend e execute:

```bash
npm run seed:stores
npm run seed:products
npm run seed:users
```

O seed de produtos cria os documentos na coleção `products` e grava cada quantidade na subcoleção `stores/{storeId}/stock`.
O seed de usuários grava os documentos na coleção `users`; ele não cria contas no Firebase Authentication.

---

### **2. Executando os Frontends (Flutter)**

Inicie o backend em um terminal:

```bash
cd apps/backend
npm start
```

Para executar a loja virtual no Chrome:

```bash
cd apps/web_app
flutter pub get
flutter run -d chrome
```

Para executar o painel admin no Chrome, use `apps/front_adm` no lugar de
`apps/web_app`.

No Android Emulator, execute qualquer uma das aplicações com:

```bash
flutter run -d emulator-5554
```

Por padrão, os apps apontam para `https://services.kvsoftware.com.br/click-collect`.
Para executar contra o backend local em Web ou emulador, configure
`API_BASE_URL`, por exemplo:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=https://api.example.com
```

O painel consulta lojas e pedidos, mas ainda não altera status nem valida
QR/PIN no balcão.

---

## 🔄 Fluxo de Demonstração do MVP (End-to-End)

1. **Checkout no E-commerce (`/checkout`):**
   - O cliente finaliza a compra, escolhe *"Retirar na Loja (Grátis)"*, informa o CEP e escolhe a unidade desejada.
2. **Confirmação e Geração de Código:**
   - O sistema gera instantaneamente o **QR Code** e o **PIN de 4 dígitos**.
3. **Consulta operacional:**
   - A equipe pode visualizar o pedido e os dados da loja no painel.
4. **Limite do MVP atual:**
   - Ainda não existem alteração de status nem validação automática no balcão.

---

## 📋 O que foi realizado

- Monorepo com backend, loja virtual e painel administrativo.
- Catálogo de produtos consumido pela API.
- Seleção de loja por CEP e disponibilidade de estoque.
- Checkout para retirada em loja.
- Criação de pedido com reserva transacional no Firestore.
- Geração e proteção por hash de PIN e token QR.
- Tela de confirmação da compra com dados de retirada.
- Tela administrativa de lojas e pedidos.
- Login administrativo com Firebase Authentication.
- Navegação, i18n, design system e testes Flutter.
- Swagger/OpenAPI e documentação de decisões arquiteturais.

## 📚 ADRs

As decisões técnicas por diretório estão em [`docs/`](docs/).
