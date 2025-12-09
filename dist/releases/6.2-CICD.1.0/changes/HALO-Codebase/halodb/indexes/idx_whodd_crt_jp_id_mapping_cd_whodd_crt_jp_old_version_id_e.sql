-- liquibase formatted sql
-- changeset HALODB:1764329281720 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_old_version_id_e.sql:null:77b5fe16f80f6c4fe5b61cd3e7e71b080080107a:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_whodd_crt_jp_old_version_id_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        whodd_crt_jp_old_version_id,
        entity_id
    );

