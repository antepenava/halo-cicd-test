-- liquibase formatted sql
-- changeset HALODB:1764329284713 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_grp_id_s12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_grp_id_s12_ver_e.sql:null:56f6d92a03ab7704eadbdecae6ceb037c9f685ee:create

create index halodb.idx_whodd_sdg_cnt_grp_id_s12_ver_e on
    halodb.whodd_sdg_content (
        group_id,
        seq_num1,
        seq_num2,
        whodd_sdg_version_id,
        entity_id
    );

