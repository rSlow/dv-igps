.PHONY: start stop update reboot build logs

# Быстрый запуск уже собранных контейнеров
start:
	docker compose up -d

# Остановка и удаление контейнеров (включая удаленные из compose-файла)
stop:
	docker compose down --remove-orphans

# Получение обновлений из Git, пересборка образов и перезапуск
update:
	git pull
	docker compose up -d --build --remove-orphans
	docker image prune -f

# Перезапуск контейнеров
reboot:
	docker compose restart

# Принудительная пересборка без git pull (удобно при локальных правках)
build:
	docker compose up -d --build --remove-orphans

# Просмотр логов в реальном времени
logs:
	docker compose logs -f
