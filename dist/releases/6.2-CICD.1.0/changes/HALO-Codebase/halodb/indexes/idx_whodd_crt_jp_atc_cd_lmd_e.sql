-- liquibase formatted sql
-- changeset HALODB:1764329279863 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_lmd_e.sql:null:22f71db729e9c9f6e4cf7df0d8ff8dafb5aa2d99:create

create index halodb.idx_whodd_crt_jp_atc_cd_lmd_e on
    halodb.whodd_crt_jp_atc_cd (
        last_modified_date,
        entity_id
    );

