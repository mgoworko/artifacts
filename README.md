# Artifacts

Milestones of my Scala libraries, in the format of a Maven repository, before they are ready for Maven Central. They
are experimental, and old versions may be removed.

```scala
resolvers += "mgoworko" at "https://mgoworko.github.io/artifacts/"
```

| Library | Artifacts |
|---|---|
| [scala-java-sql](https://github.com/mgoworko/scala-java-sql) | `scala-java-sql`, `scala-jdbc-base` |
| [scala-config-logging](https://github.com/mgoworko/scala-config-logging) | `scala-config-facade`, `scala-logging-facade` |
| [scala-postgres-jdbc](https://github.com/mgoworko/scala-postgres-jdbc) | `scala-postgres-jdbc`, `scala-postgres-jdbc-js`, `scala-postgres-jdbc-core`, `scala-jdbc-pool` |
| [scala-reactive-streams](https://github.com/mgoworko/scala-reactive-streams) | `scala-reactive-streams` |
| [slick-cross](https://github.com/mgoworko/slick-cross) | `slick-cross` |
| [scala-sql-migrations](https://github.com/mgoworko/scala-sql-migrations) | `scala-sql-migrations`, `scala-sql-migrations-slick` |

The versions are in the releases of each library. A published version is never changed.

Release workflows of the libraries add the artifacts with `add.sh`, each with a deploy key of its own.
