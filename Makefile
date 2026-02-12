up:
	docker-compose up -d
down:
	docker-compose down
test:
	@echo "Testing healthz:"
	curl -i http://localhost:8080/healthz
	@echo "\nFlood test (expecting 429 errors):"
	for i in {1..20}; do curl -s -o /dev/null -w "%{http_code} " http://localhost:8080/; done
