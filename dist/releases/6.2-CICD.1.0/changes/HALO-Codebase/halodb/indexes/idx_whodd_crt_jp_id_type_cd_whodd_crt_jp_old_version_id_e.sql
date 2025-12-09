-- liquibase formatted sql
-- changeset HALODB:1764329282491 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_old_version_id_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_old_version_id_e.sql:null:b6c1e99f61d01e0c982149a656622cca44f98481:create

create index halodb.idx_whodd_crt_jp_id_type_cd_whodd_crt_jp_old_version_id_e on
    halodb.whodd_crt_jp_id_type_cd (
        whodd_crt_jp_old_version_id,
        entity_id
    );

