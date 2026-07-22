## build stage ##
FROM maven:3.5.3-jdk-8-alpine AS build

WORKDIR /app
COPY . .
RUN mvn install -DskipTests=true

## run stage ##
FROM alpine:3.23.5

RUN apk add openjdk8

RUN adduser -D shoeshop

WORKDIR /run
COPY --from=build /app/target/shoe-ShoppingCart-0.0.1-SNAPSHOT.jar /run/shoe-ShoppingCart-0.0.1-SNAPSHOT.jar

RUN chown -R shoeshop:shoeshop /run
USER shoeshop

EXPOSE 8080

ENTRYPOINT ["java","-jar","shoe-ShoppingCart-0.0.1-SNAPSHOT.jar"]
