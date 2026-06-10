# 📚 EduTrack AI - Documentação Técnica Oficial

## 1. Visão Geral do Projeto

**EduTrack AI** é um sistema moderno de gestão acadêmica projetado para facilitar o acompanhamento e a organização de disciplinas e tarefas acadêmicas. O sistema permite que estudantes e professores gerenciem o cronograma de aulas, atividades e prazos de forma eficiente e intuitiva.

---

## 2. Stack Tecnológico

O EduTrack AI foi desenvolvido utilizando tecnologias modernas e eficientes para garantir alta performance e escalabilidade.

### Front-end
- **[React](https://react.dev/)**: Biblioteca JavaScript para construção da interface de usuário.
- **[Vite](https://vitejs.dev/)**: Ferramenta de build de última geração que proporciona um ambiente de desenvolvimento extremamente rápido.
- **[Node.js](https://nodejs.org/)**: Ambiente de execução JavaScript (utilizado no ecossistema e ferramentas de build).

### Back-end
- **[Xano DB](https://www.xano.com/)**: Plataforma No-Code robusta para construção do banco de dados e lógica de back-end.
- **REST APIs**: Padrão de arquitetura utilizado para a comunicação ágil e segura entre o front-end e o banco de dados Xano.

---

## 3. Arquitetura de Dados

A base de dados do EduTrack AI é estruturada para gerenciar as disciplinas e as respectivas tarefas de forma relacional.

### Tabela: `subjects`
Armazena as informações principais das disciplinas cursadas ou lecionadas.

| Campo | Tipo | Descrição |
| :--- | :--- | :--- |
| `id` | `UUID/Integer` | Identificador único da disciplina (Primary Key). |
| `nome` | `String` | Nome da disciplina. |
| `professor` | `String` | Nome do professor responsável. |
| `carga_horaria` | `Integer` | Carga horária total da disciplina em horas. |
| `descricao` | `Text` | Descrição e ementa da disciplina. |
| `data_inicio` | `Date` | Data de início das aulas. |
| `data_fim` | `Date` | Data de término das aulas. |
| `user_id` | `UUID/Integer` | Identificador do usuário dono do registro (Foreign Key). |

### Tabela: `academic_tasks`
Armazena as atividades, trabalhos ou provas associados a uma disciplina específica.

| Campo | Tipo | Descrição |
| :--- | :--- | :--- |
| `id` | `UUID/Integer` | Identificador único da tarefa (Primary Key). |
| `titulo` | `String` | Título ou nome da tarefa. |
| `descricao` | `Text` | Detalhes e instruções da tarefa. |
| `data_vencimento` | `DateTime` | Prazo limite para conclusão ou entrega. |
| `status` | `String` | Situação da tarefa (ex: "Pendente", "Em Andamento", "Concluída"). |
| `subject_id` | `UUID/Integer` | Identificador da disciplina relacionada (Foreign Key -> `subjects.id`). |

---

## 4. Documentação da API (Endpoints)

As APIs seguem os princípios REST e trafegam dados no formato JSON. Abaixo estão detalhados os endpoints para as entidades do sistema.

### 4.1. Endpoints - Subjects (Disciplinas)

#### `GET /subjects`
- **Descrição:** Retorna a lista de todas as disciplinas associadas ao usuário.
- **Resposta de Sucesso:** `200 OK` - Array de objetos `subjects`.

#### `POST /subjects`
- **Descrição:** Cria uma nova disciplina.
- **Corpo da Requisição (Expected Data):**
  ```json
  {
    "nome": "string",
    "professor": "string",
    "carga_horaria": "integer",
    "descricao": "string",
    "data_inicio": "date",
    "data_fim": "date",
    "user_id": "integer"
  }
  ```
- **Resposta de Sucesso:** `201 Created` - Objeto da disciplina criada.

#### `PUT /PATCH /subjects/{id}`
- **Descrição:** Atualiza os dados de uma disciplina existente.
- **Parâmetros de Rota:** `id` (Identificador da disciplina).
- **Corpo da Requisição:** Campos a serem atualizados (parciais ou totais).
- **Resposta de Sucesso:** `200 OK` - Objeto atualizado.

#### `DELETE /subjects/{id}`
- **Descrição:** Remove uma disciplina do sistema.
- **Parâmetros de Rota:** `id` (Identificador da disciplina).
- **Resposta de Sucesso:** `204 No Content` ou `200 OK`.

### 4.2. Endpoints - Academic Tasks (Tarefas)

#### `GET /academic_tasks`
- **Descrição:** Retorna a lista de tarefas acadêmicas. Pode aceitar um parâmetro de query (ex: `?subject_id=123`) para filtrar as tarefas de uma disciplina específica.
- **Resposta de Sucesso:** `200 OK` - Array de objetos `academic_tasks`.

#### `POST /academic_tasks`
- **Descrição:** Cria uma nova tarefa acadêmica vinculada a uma disciplina.
- **Corpo da Requisição (Expected Data):**
  ```json
  {
    "titulo": "string",
    "descricao": "string",
    "data_vencimento": "datetime",
    "status": "string",
    "subject_id": "integer"
  }
  ```
- **Resposta de Sucesso:** `201 Created` - Objeto da tarefa criada.

#### `PUT /PATCH /academic_tasks/{id}`
- **Descrição:** Atualiza os dados ou o status de uma tarefa existente.
- **Parâmetros de Rota:** `id` (Identificador da tarefa).
- **Corpo da Requisição:** Campos a serem atualizados.
- **Resposta de Sucesso:** `200 OK` - Objeto atualizado.

#### `DELETE /academic_tasks/{id}`
- **Descrição:** Remove uma tarefa acadêmica.
- **Parâmetros de Rota:** `id` (Identificador da tarefa).
- **Resposta de Sucesso:** `204 No Content` ou `200 OK`.

---

## 5. Guia de Instalação e Execução

Para rodar a aplicação front-end localmente em seu ambiente de desenvolvimento, siga os passos abaixo:

1. Certifique-se de ter o **[Node.js](https://nodejs.org/)** instalado na sua máquina.
2. Abra o terminal na pasta raiz do projeto.
3. Instale as dependências do projeto executando o comando:
   ```bash
   npm install
   ```
4. Após a conclusão da instalação, inicie o servidor de desenvolvimento:
   ```bash
   npm run dev
   ```
5. O terminal exibirá uma URL (geralmente `http://localhost:5173`). Clique ou copie e cole no seu navegador para acessar o sistema localmente.
