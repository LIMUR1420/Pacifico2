# Ejecución por Tags
mvn test -Dkarate.options="--tags @createWithList"

# Ejecución por entornos
mvn test -Dkarate.options="--tags @createWithList" -Dkarate.env="dev"