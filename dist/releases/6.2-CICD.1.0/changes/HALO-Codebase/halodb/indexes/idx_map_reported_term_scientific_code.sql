-- liquibase formatted sql
-- changeset HALODB:1764329172448 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_scientific_code.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_scientific_code.sql:null:aa0d4966f3c4187f9d75bc0178ea0cdcd292cecb:create

create index halodb.idx_map_reported_term_scientific_code on
    halodb.map_reported_term (
        scientific_code
    );

