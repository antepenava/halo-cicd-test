-- liquibase formatted sql
-- changeset HALODB:1764329281656 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_new_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_new_version_id_e.sql:null:3ba2adb8d2ec2ac71b772cb7a966271a6e410bf8:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_new_version_id_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        whodd_crt_jp_new_version_id,
        entity_id
    );

