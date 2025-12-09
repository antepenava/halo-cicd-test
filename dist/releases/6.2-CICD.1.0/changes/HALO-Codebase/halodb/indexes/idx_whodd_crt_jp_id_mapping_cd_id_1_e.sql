-- liquibase formatted sql
-- changeset HALODB:1764329281230 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_id_1_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_id_1_e.sql:null:1b56780bda9847bd83dde8361000d111cbd43811:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_1_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_1,
        entity_id
    );

