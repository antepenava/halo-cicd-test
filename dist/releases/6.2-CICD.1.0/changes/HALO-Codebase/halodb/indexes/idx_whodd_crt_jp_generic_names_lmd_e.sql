-- liquibase formatted sql
-- changeset HALODB:1764329281030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_generic_names_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_generic_names_lmd_e.sql:null:3c1bd0fd6ba64d51554c14d011ec0e14402bb2bb:create

create index halodb.idx_whodd_crt_jp_generic_names_lmd_e on
    halodb.whodd_crt_jp_generic_names (
        last_modified_date,
        entity_id
    );

