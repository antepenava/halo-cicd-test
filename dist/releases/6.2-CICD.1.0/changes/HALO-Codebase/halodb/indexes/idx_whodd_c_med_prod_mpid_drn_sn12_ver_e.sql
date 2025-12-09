-- liquibase formatted sql
-- changeset HALODB:1764329270722 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_mpid_drn_sn12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_mpid_drn_sn12_ver_e.sql:null:5801959afe0457fa94d3628821f87cd0f735c223:create

create unique index halodb.idx_whodd_c_med_prod_mpid_drn_sn12_ver_e on
    halodb.whodd_c_med_prod (
        med_prod_id,
        drug_record_num,
        seq_num1,
        seq_num2,
        whodd_c_version_id,
        entity_id
    );

