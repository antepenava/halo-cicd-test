-- liquibase formatted sql
-- changeset HALODB:1764329254696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_text_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_text_lmd_e.sql:null:90f622f914d9e5f6b3c13d1644e2924e3e1ea648:create

create index halodb.idx_whodd_b_atc_text_lmd_e on
    halodb.whodd_b_atc_text (
        last_modified_date,
        entity_id
    );

