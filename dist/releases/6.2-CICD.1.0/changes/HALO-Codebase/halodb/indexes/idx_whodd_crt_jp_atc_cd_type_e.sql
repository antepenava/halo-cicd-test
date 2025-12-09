-- liquibase formatted sql
-- changeset HALODB:1764329279949 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_atc_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_atc_cd_type_e.sql:null:22b0f65d1a7cc60cc596c006ebe9d9389869505c:create

create index halodb.idx_whodd_crt_jp_atc_cd_type_e on
    halodb.whodd_crt_jp_atc_cd (
        cd_type,
        entity_id
    );

