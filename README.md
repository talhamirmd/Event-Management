
# 📌 About the Project

The **Event Management System** is a web-based application that helps users manage events from one place.

The application is divided into two main parts:

* **Frontend** — Built with React and Vite. This is the part users interact with.
* **Backend** — Built with Laravel and PHP. This handles the API, authentication, database operations, and business logic.

The project uses **PostgreSQL** for database storage and communicates between the frontend and backend through a **REST API**.

---

# 🛠️ Technologies Used

| Part                     | Technology              |
| ------------------------ | ----------------------- |
| Frontend                 | React                   |
| Frontend Build Tool      | Vite                    |
| UI Framework             | Material UI             |
| Backend                  | Laravel / PHP           |
| Database                 | PostgreSQL              |
| API                      | REST API                |
| Frontend Package Manager | npm                     |
| Backend Package Manager  | Composer                |
| Containerization         | Docker / Docker Compose |

---

# 📂 Project Structure

The project is organized into two main folders:

```text
event/
│
├── backend/                 
│   ├── composer.json        
│   └── .env.example         
│
├── frontend/               
│   ├── package.json         
│   └── package-lock.json
│
├── install.bat              
├── docker-compose.yml       
└── README.md               
```

### Backend

The `backend` folder contains the Laravel application.

It is responsible for:

* User authentication
* API endpoints
* Database operations
* Event management
* Notifications
* Business logic

### Frontend

The `frontend` folder contains the React application.

It is responsible for:

* Login and registration screens
* Event management interface
* User interface
* Forms
* API communication
* Responsive design

---

# ✨ Main Features

## 📅 Event Management

Users can:

* Create events
* Update events
* Manage existing events
* Organize event information

## 🔔 Notifications

The system supports notifications for event attendees, including:

* Email notifications
* Push notifications

## 🔐 User Authentication

The application provides secure user authentication, including:

* Login
* Registration
* Backend authentication

## 📱 Responsive Design

The frontend is built with **Material UI** and is designed to work across:

* Desktop
* Tablet
* Mobile devices

---

# 💻 Installation

There are two ways to run the project:

1. **Normal installation** — Run Laravel and React directly on your computer.
2. **Docker** — Run the application using Docker containers.

---

# ⚡ Quick Installation — One Command

The project includes an `install.bat` file that automatically installs the required dependencies for both the backend and frontend.

## Prerequisites

Before running the installation script, make sure you have installed:

* PHP
* Composer
* Node.js
* npm
* PostgreSQL
* Git

---

## 📦 Install Everything

Open the project in **Visual Studio Code**, open the terminal, and make sure you are in the project root directory.

Then run:

```powershell
.\install.bat
```

The script automatically:

1. Enters the Laravel backend folder.
2. Installs all Laravel/PHP dependencies using Composer.
3. Creates the `.env` file from `.env.example` if it does not exist.
4. Generates the Laravel application key.
5. Enters the React frontend folder.
6. Installs all React/JavaScript dependencies using npm.

After the command finishes, all project dependencies will be installed.

---

# 📄 Installation Script

The project root contains:

```text
event/
│
├── backend/
├── frontend/
├── install.bat
├── docker-compose.yml
└── README.md
```

The `install.bat` file contains:

```bat
@echo off

echo Installing Laravel dependencies...
cd backend
composer install

echo Setting up Laravel...
if not exist .env copy .env.example .env
php artisan key:generate

echo Installing React dependencies...
cd ..\frontend
npm install

echo.
echo ====================================
echo All dependencies installed!
echo ====================================
pause
```

### What does `install.bat` do?

| Command                    | Purpose                                |
| -------------------------- | -------------------------------------- |
| `composer install`         | Installs Laravel/PHP dependencies      |
| `copy .env.example .env`   | Creates the Laravel environment file   |
| `php artisan key:generate` | Generates the Laravel application key  |
| `npm install`              | Installs React/JavaScript dependencies |

> **Note:** This project does not use Python, so `pip install -r requirements.txt` is not required. Laravel uses **Composer** for PHP dependencies, while React uses **npm** for JavaScript dependencies.

---

# 🗄️ Database Configuration

After installing the dependencies, configure your database.

Open:

```text
backend/.env
```

Configure your PostgreSQL database:

```env
DB_DATABASE=your_database
DB_USERNAME=your_username
DB_PASSWORD=your_password
```

You may also need to configure your email settings:

```env
MAIL_FROM_ADDRESS="test@example.com"
MAIL_FROM_NAME="test co"
MAIL_DOMAIN_NAME="test.com"
```

Replace the example values with your actual database and email configuration.

---

# 🗃️ Database Migration

After configuring the database, run the Laravel migrations.

From the project root:

```bash
cd backend
php artisan migrate
```

This creates the required database tables.

---

# ▶️ Running the Application

The application has two parts: the **Laravel backend** and the **React frontend**.

It is recommended to run each one in a separate terminal.

---

## Terminal 1 — Backend

Open a terminal and run:

```bash
cd backend
php artisan serve
```

The Laravel backend will normally be available at:

```text
http://localhost:8000
```

The API will be available at:

```text
http://localhost:8000/api
```

---

## Terminal 2 — Frontend

Open another terminal and run:

```bash
cd frontend
npm run dev
```

The React application will normally be available at:

```text
http://localhost:3000
```

Open the frontend in your browser:

```text
http://localhost:3000
```

---

# 🔄 Complete Local Setup

For someone setting up the project for the first time, the process is:

### Step 1 — Clone the repository

```bash
git clone <repository-url>
```

### Step 2 — Enter the project

```bash
cd event
```

### Step 3 — Install all dependencies

```powershell
.\install.bat
```

### Step 4 — Configure the environment

Open:

```text
backend/.env
```

Configure the database and other required settings.

### Step 5 — Run migrations

```bash
cd backend
php artisan migrate
```

### Step 6 — Start the backend

```bash
php artisan serve
```

### Step 7 — Open a second terminal

Go back to the project root:

```bash
cd ..
```

Then start the frontend:

```bash
cd frontend
npm run dev
```

### Step 8 — Open the application

Go to:

```text
http://localhost:3000
```

---

# 🐳 Running with Docker

Docker allows you to run the application using containers instead of manually setting up all services.

## Prerequisites

Install:

* Docker
* Docker Compose

Docker can be downloaded from:

https://www.docker.com/get-started

---

## Step 1 — Clone the Repository

```bash
git clone https://github.com/your-username/your-laravel-project.git
```

Enter the project directory:

```bash
cd your-laravel-project
```

---

## Step 2 — Configure the Environment

Make sure an `.env` file exists in the project root.

If it does not exist:

```bash
cp .env.example .env
```

Configure your PostgreSQL database:

```env
POSTGRES_USER=your_username
POSTGRES_PASSWORD=your_password
POSTGRES_DB=your_db_name
```

Configure your email settings:

```env
MAIL_FROM_ADDRESS="info@example.com"
MAIL_FROM_NAME="Example Company"
MAIL_DOMAIN_NAME="example.com"
```

Replace the example values with your actual configuration.

---

## Step 3 — Start Docker

Build and start the containers:

```bash
docker-compose up --build -d
```

The `-d` option runs the containers in the background.

---

## Step 4 — Generate the Laravel Application Key

Run:

```bash
docker-compose exec <backend-container-name> php artisan key:generate
```

Replace `<backend-container-name>` with the actual name of your backend container.

---

## Step 5 — Run Database Migrations

Run:

```bash
docker-compose exec <backend-container-name> php artisan migrate
```

This creates the required database tables.

---

# 🛑 Stop Docker

When you want to stop the application, run:

```bash
docker-compose down
```

This stops and removes the running containers.

---

# 🔐 Environment Variables

The `.env` file contains configuration such as:

* Database credentials
* Email configuration
* Application settings
* Other environment-specific values

**Do not upload your `.env` file to GitHub** if it contains passwords, API keys, database credentials, or other secrets.

Instead, keep `.env.example` in the repository and use it as a template.

---

# 📡 Application URLs

## Live Application

```text
http://3.124.218.154:3000/login
```

## Local Frontend

```text
http://localhost:3000
```

## Local Backend

```text
http://localhost:8000
```

## Local Backend API

```text
http://localhost:8000/api
```

---

# 🔄 Development Workflow

During development, you normally need two terminals.

### Backend Terminal

```bash
cd backend
php artisan serve
```

### Frontend Terminal

```bash
cd frontend
npm run dev
```

The React frontend communicates with the Laravel backend through the REST API.

---

# 📦 Dependency Management

This project does not use Python's `requirements.txt`.

Instead, each part of the project manages its own dependencies:

### Backend

Laravel dependencies are defined in:

```text
backend/composer.json
```

Install them using:

```bash
cd backend
composer install
```

### Frontend

React dependencies are defined in:

```text
frontend/package.json
```

Install them using:

```bash
cd frontend
npm install
```

### One-command installation

Both can be installed automatically using:

```powershell
.\install.bat
```

---

# 📝 License

This project is licensed under the **MIT License**.

---

# 📌 Project Summary

In simple terms, the application works like this:

```text
                    EVENT MANAGEMENT SYSTEM
                              │
                ┌─────────────┴─────────────┐
                │                           │
             FRONTEND                    BACKEND
           React + Vite                 Laravel + PHP
                │                           │
                │        REST API            │
                └─────────────┬─────────────┘
                              │
                          DATABASE
                          PostgreSQL
```

### Frontend

The **React frontend** is what users see and interact with.

### Backend

The **Laravel backend** handles:

* Authentication
* Events
* Notifications
* Database operations
* Business logic
* API requests

### Database

The **PostgreSQL database** stores:

* Users
* Events
* Event-related information
* Other application data

