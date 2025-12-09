-- liquibase formatted sql
-- changeset HALODB:1764329282425 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_new_version_id_e.sql:null:d49c961f1861181f1ea63070b185d8b754174e2f:create

create index halodb.idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_new_version_id_e on
    halodb.whodd_crt_jp_id_type_cd (
        whodd_crt_jp_new_version_id,
        entity_id
    );

