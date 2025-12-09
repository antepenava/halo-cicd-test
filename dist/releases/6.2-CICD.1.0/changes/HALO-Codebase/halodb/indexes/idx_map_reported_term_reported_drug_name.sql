-- liquibase formatted sql
-- changeset HALODB:1764329172278 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_reported_term_reported_drug_name.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_reported_term_reported_drug_name.sql:null:d067f3ea5b981f47da5da8cc8dc19f57a20681e1:create

create index halodb.idx_map_reported_term_reported_drug_name on
    halodb.map_reported_term (
        reported_drug_name
    );

