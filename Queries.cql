// EJERCICIO 1
MATCH (n)-[r]->(m)
RETURN n, r, m

// EJERICIO2
MERGE (p:Person {name: 'Michael Caine'})

MATCH (p:Person {name: 'Michael Caine'})
RETURN p

MERGE (p:Person {name: 'Katie Holmes'})
MERGE (m:Movie {title: 'The Dark Knight'})
RETURN p, m

MATCH (p:Person {name: 'Michael Caine'})
MATCH (m:Movie {title: 'The Dark Knight'})
MERGE (p)-[r:ACTED_IN]->(m)
RETURN p, r, m

MATCH (p:Person {name: 'Michael Caine'})-[r:ACTED_IN]->(m:Movie {title: 'The Dark Knight'})
RETURN p, r, m

MERGE (p:Person {name: 'Chadwick Boseman'})
MERGE (m:Movie {title: 'Black Panther'})
MERGE (p)-[r:ACTED_IN]->(m)
RETURN p, r, m

MATCH (p:Person {name: 'Chadwick Boseman'})-[r:ACTED_IN]->(m:Movie {title: 'Black Panther'})
RETURN p, r, m

MERGE (p:Person {name: 'Emily Blunt'})
MERGE (m:Movie {title: 'A Quiet Place'})
MERGE (p)-[r:ACTED_IN]->(m)
RETURN p, r, m

//EJERCICIO3

MATCH (p:Person {name: 'Michael Caine'})
MERGE (m:Movie {title: 'Batman Begins'})
MERGE (p)-[r:ACTED_IN {roles: 'Alfred Penny'}]->(m)
RETURN p,m,r

MATCH (p:Person {name: 'Michael Caine'})
MATCH (m:Movie {title: 'The Dark Knight'})
MERGE (p)-[r:ACTED_IN {roles: 'Alfred Penny'}]->(m)
RETURN p,m,r

MATCH (p:Person {name: 'Michael Caine'})-[r:ACTED_IN]->(m:Movie {title: 'The Dark Knight'})
SET r.year = 2008
RETURN p, r, m

MATCH (p:Person {name: 'Michael Caine'})-[r:ACTED_IN]->(m:Movie {title: 'The Dark Knight'})
WHERE r.roles IS NULL
DELETE r

MATCH (p:Person {name: 'Michael Caine'})-[r:ACTED_IN]->(m:Movie {title: 'The Dark Knight'})
REMOVE r.roles
RETURN p,r,m

MATCH (m:Movie {title: 'The Matrix'})
MERGE (p:Person {name: 'Jane Doe'})
MERGE (p)-[r:ACTED_IN]->(m)
RETURN p,r,m

MATCH (p:Person)-[r:ACTED_IN]->(m:Movie {title: 'The Matrix'})
RETURN p,r,m

MATCH (actor:Person)-[:ACTED_IN]->(m:Movie)<-[:DIRECTED]-(director:Person)
RETURN actor.name AS actor, director.name AS director, COUNT(m) AS peliculas_juntos
ORDER BY peliculas_juntos DESC
LIMIT 1

MATCH (p:Person {name: 'Tom Cruise'})-[r]->(m:Movie)
RETURN p, r, m

MATCH (n)
DETACH DELETE n
