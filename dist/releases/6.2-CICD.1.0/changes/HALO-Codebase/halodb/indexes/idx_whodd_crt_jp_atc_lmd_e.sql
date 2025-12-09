-- liquibase formatted sql
-- changeset HALODB:1764329280320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_lmd_e.sql:null:fb564e857cb87b593929e6f9b0dd711ee60a6a92:create

create index halodb.idx_whodd_crt_jp_atc_lmd_e on
    halodb.whodd_crt_jp_atc (
        last_modified_date,
        entity_id
    );

