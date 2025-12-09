-- liquibase formatted sql
-- changeset HALODB:1764329281417 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_2_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_2_e.sql:null:7b1dc562033a7951202837109c52f336e5482a52:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_2_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_mapping_type_2,
        entity_id
    );

