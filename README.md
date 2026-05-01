# opencode-docker

Docker-контейнер для запуска AI-ассистента [opencode](https://opencode.ai) с поддержкой локальных LLM моделей через Ollama.

## О проекте

Проект предоставляет готовое Docker-окружение для работы с opencode — интерактивным CLI-инструментом для помощи в разработке ПО. Контейнер включает:

- **opencode** — AI-ассистент для инженерных задач (через Homebrew)
- **Ollama** — runtime для запуска LLM моделей локально (через Homebrew)
- **ttyd** — веб-терминал для доступа к opencode через браузер
- **agentplane** — фреймворк для управления задачами и оркестрации агентов

## Технологии

- Docker / Docker Compose
- Ubuntu 22.04
- Homebrew (Linuxbrew)
- ttyd — веб-интерфейс терминала
- Ollama — локальные LLM модели
- agentplane — task management

## Быстрый старт

### Предварительные требования

- Docker
- Docker Compose

### Сборка и запуск

1. Соберите Docker-образ:
```bash
docker build -t opencode-docker:latest .
```

2. Запустите контейнер через docker compose:
```bash
docker compose up -d
```

3. Откройте веб-терминал в браузере:
```
http://localhost:7681
```

### Использование

После открытия терминала в браузере вы получите доступ к opencode. Рабочая директория контейнера — `/work`, подключенная как volume к локальной папке `./work`.

Основные команды opencode:
```bash
opencode "ваш запрос"
```

### Структура volumes

- `./skills` → `/home/opencodeuser/.claude/skills` — навыки (skills) для opencode
- `./agents` → `/home/opencodeuser/.claude/agents` — агенты
- `./ollama` → `/home/opencodeuser/.ollama` — модели Ollama
- `./work` → `/work` — рабочая директория с результатами

### Обновление

Для обновления opencode и зависимостей до актуальных версий:
```bash
./update.sh
```

Скрипт пересоберет образ и перезапустит контейнер.

### Остановка

```bash
docker compose down
```

## Конфигурация

Порт по умолчанию: `7681` (настраивается в docker-compose.yml)

Размер шрифта и семейство шрифтов терминала настраиваются в параметрах команды ttyd (см. docker-compose.yml).
