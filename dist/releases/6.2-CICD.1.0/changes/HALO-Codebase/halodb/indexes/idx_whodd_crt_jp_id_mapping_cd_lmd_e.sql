-- liquibase formatted sql
-- changeset HALODB:1764329281538 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_crt_jp_id_mapping_cd_lmd_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_crt_jp_id_mapping_cd_lmd_e.sql:null:0de11ab4ed18389fe4f880d91494f23ad64e20f4:create

create index halodb.idx_whodd_crt_jp_id_mapping_cd_lmd_e on
    halodb.whodd_crt_jp_id_mapping_cd (
        last_modified_date,
        entity_id
    );

