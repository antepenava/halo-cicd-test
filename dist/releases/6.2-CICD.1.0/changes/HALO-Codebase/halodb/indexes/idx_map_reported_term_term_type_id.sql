-- liquibase formatted sql
-- changeset HALODB:1764329172788 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_term_type_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_term_type_id.sql:null:612cc6ddde1dae8d85045a92b55a70b77121db91:create

create index halodb.idx_map_reported_term_term_type_id on
    halodb.map_reported_term (
        term_type_id
    );

