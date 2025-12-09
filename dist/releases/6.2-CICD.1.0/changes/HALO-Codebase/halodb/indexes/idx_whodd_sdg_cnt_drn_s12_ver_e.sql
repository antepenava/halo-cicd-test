-- liquibase formatted sql
-- changeset HALODB:1764329284521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_sdg_cnt_drn_s12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_sdg_cnt_drn_s12_ver_e.sql:null:02b56932f429f0c2550dcb215d9535e6abb06b76:create

create index halodb.idx_whodd_sdg_cnt_drn_s12_ver_e on
    halodb.whodd_sdg_content (
        drug_record_num,
        seq_num1,
        seq_num2,
        whodd_sdg_version_id,
        entity_id
    );

