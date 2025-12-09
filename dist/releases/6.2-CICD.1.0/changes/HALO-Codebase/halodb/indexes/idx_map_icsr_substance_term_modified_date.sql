-- liquibase formatted sql
-- changeset HALODB:1764329171461 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_modified_date.sql:null:71bdf8aa1f5928be0c952b0094302b7491c1e4ff:create

create index halodb.idx_map_icsr_substance_term_modified_date on
    halodb.map_icsr_substance_term (
        modified_date
    );

