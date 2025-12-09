-- liquibase formatted sql
-- changeset HALODB:1764329281591 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_type_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_type_e.sql:null:eb7c4270d6a612b7b0177f9099e3197f9f79c5b2:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_type_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        cd_type,
        entity_id
    );

