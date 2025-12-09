-- liquibase formatted sql
-- changeset HALODB:1764329284583 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_drn_s1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_drn_s1_ver_e.sql:null:8a63b27e7b817299187d33567bfaba97390eea21:create

create index halodb.idx_whodd_sdg_cnt_drn_s1_ver_e on
    halodb.whodd_sdg_content (
        drug_record_num,
        seq_num1,
        whodd_sdg_version_id,
        entity_id
    );

