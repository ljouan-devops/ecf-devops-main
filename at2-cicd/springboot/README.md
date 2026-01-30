# AT2 - Backend Spring Boot

## Local
```bash
mvn test
mvn spring-boot:run
# http://localhost:8080/
```

## Docker
```bash
docker build -t hello-spring:latest .
docker run --rm -p 8080:8080 hello-spring:latest
# http://localhost:8080/
```
