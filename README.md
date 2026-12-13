# Library Management Database

*Relational Database Design and SQL Implementation*

A relational database designed for a multi-branch library system, supporting book cataloging, inventory management, staff administration, memberships, loans, fines, and reservations.

## Repository Structure

```
library-management-database/
├── diagrams/
│   ├── EER Diagram.jpg                          # Enhanced Entity-Relationship 
│   └── Relational Data Model.jpg                # Relational schema (18 tables)
├── docs/
│   └── library-management-database-report.pdf   # Full technical report
├── sql/
│   ├── create.sql                               # Schema and constraints
│   ├── insert.sql                               # Sample data
│   └── queries.sql                              # Requirement-based queries
└── README.md
```

## Database Design

- Enhanced Entity-Relationship (EER) modeling
- Relational schema mapping across 18 tables
- Normalization analysis through Third Normal Form (3NF)
- Entity and referential integrity constraints
- Supertype and subtype relationships

## SQL Implementation

| Script | Description |
|---|---|
| [create.sql](sql/create.sql) | Schema definition and integrity constraints |
| [insert.sql](sql/insert.sql) | Sample data population |
| [queries.sql](sql/queries.sql) | Queries addressing functional requirements |

## Execution

Using MySQL, select an empty database and execute the SQL scripts in the following order:

1. `create.sql`
2. `insert.sql`
3. `queries.sql`

## Documentation

- [Technical Report](docs/library-management-database-report.pdf)
- [EER Diagram](diagrams/EER%20Diagram.jpg)
- [Relational Data Model](diagrams/Relational%20Data%20Model.jpg)

## Authorship

**Ekaterina Zandian**

Department of Computer Science  
California State University, Fullerton

Fall 2025