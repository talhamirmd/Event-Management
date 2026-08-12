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