-- liquibase formatted sql
-- changeset HALODB:1764329282175 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_type_cd_id_mapping_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_type_cd_id_mapping_type_e.sql:null:6cde7244188aa1464dc2b7b9fad3e7a7c2316bd2:create

create index halodb.idx_whodd_crt_jp_id_type_cd_id_mapping_type_e on
    halodb.whodd_crt_jp_id_type_cd (
        id_mapping_type,
        entity_id
    );

