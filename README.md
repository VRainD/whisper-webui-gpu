# Whisper WebUI GPU package

Готовый пакет для локального запуска Whisper WebUI с GPU через Docker Desktop.

## Требования
- Windows 10/11
- Docker Desktop в режиме Linux containers
- WSL2
- NVIDIA GPU и рабочий `--gpus all`

## Быстрый старт
1. Распакуйте архив в любую папку.
2. Запустите `start.bat`.
3. Откройте в браузере: `http://127.0.0.1:7860`

## Управление
- `start.bat` — запуск
- `stop.bat` — остановка
- `restart.bat` — перезапуск
- `logs.bat` — логи контейнера
- `update-image.bat` — обновить образ и перезапустить
- `remove.bat` — удалить контейнер

## Что внутри
Используется проверенный образ:
`jhj0517/whisper-webui:v1.0.8-4def223`

В `docker-compose.yml` уже добавлены:
- `GRADIO_SERVER_NAME=0.0.0.0`
- `GRADIO_SERVER_PORT=7860`
- проброс порта `7860:7860`
- volume `./data:/root/.cache` для кэша моделей
- резервирование NVIDIA GPU

## Ручная проверка
Если нужно проверить контейнер вручную:
```bat
docker compose ps
docker compose logs -f
```
