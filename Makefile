.PHONY: all build-binary clean docker-build docker-run test

build-binary:
	docker buildx build --platform linux/amd64 -f Dockerfile.build --load -t s21-builder .
	docker run --rm --platform linux/amd64 -v "$$PWD:/out" s21-builder
	mkdir -p lib && mv libs21_hash.so lib/
	@echo "✅ libs21_hash.so готов!"

docker-build:
	docker buildx build --platform linux/amd64 --load -t s21-ctf .

docker-run:
	docker run --rm --platform linux/amd64 s21-ctf

clean:
	docker rmi s21-builder s21-ctf 2>/dev/null || true
	rm -rf lib/ build/ libs21_hash.so

cpp-only:
	mkdir -p lib
	g++ -shared -fPIC \
		-I/usr/lib/jvm/default-java/include \
		-I/usr/lib/jvm/default-java/include/linux \
		-o libs21_hash.so s21_hash.cpp
	@echo "✅ libs21_hash.so compiled!"

all: docker-build docker-run