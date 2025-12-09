-- liquibase formatted sql
-- changeset HALODB:1764329279511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_atc_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_atc_ver_e.sql:null:23f8465ae4f43a2d6ae5daf1c29b6fc812f74f06:create

create index halodb.idx_whodd_crt_jp_atc_atc_ver_e on
    halodb.whodd_crt_jp_atc (
        atc_code,
        whodd_crt_jp_version_id,
        entity_id
    );

