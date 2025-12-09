-- liquibase formatted sql
-- changeset HALODB:1764329281293 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_id_2_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_id_2_e.sql:null:195809173853ccf8594954eb75774af00a000177:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_2_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_2,
        entity_id
    );

