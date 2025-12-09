-- liquibase formatted sql
-- changeset HALODB:1764329284456 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_drn_s12_grp_id_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_drn_s12_grp_id_ver_e.sql:null:b37edf786f142bd07f6c19bc43c3e4a6870d3847:create

create unique index halodb.idx_whodd_sdg_cnt_drn_s12_grp_id_ver_e on
    halodb.whodd_sdg_content (
        drug_record_num,
        seq_num1,
        seq_num2,
        group_id,
        whodd_sdg_version_id,
        entity_id
    );

