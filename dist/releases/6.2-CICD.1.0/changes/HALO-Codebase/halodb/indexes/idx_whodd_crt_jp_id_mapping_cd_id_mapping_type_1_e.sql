-- liquibase formatted sql
-- changeset HALODB:1764329281357 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_1_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_1_e.sql:null:c7910618b219130f1f252de135c59c6195faad45:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_id_mapping_type_1_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        id_mapping_type_1,
        entity_id
    );

