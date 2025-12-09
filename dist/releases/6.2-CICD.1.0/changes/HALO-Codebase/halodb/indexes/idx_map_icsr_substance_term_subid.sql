-- liquibase formatted sql
-- changeset HALODB:1764329171716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_map_icsr_substance_term_subid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_map_icsr_substance_term_subid.sql:null:0b8a7886d526199b0a40d40e667e25ef12350515:create

create index halodb.idx_map_icsr_substance_term_subid on
    halodb.map_icsr_substance_term (
        reported_subid
    );

