-- liquibase formatted sql
-- changeset HALODB:1764329269542 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_c_med_prod_drn_sn1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_c_med_prod_drn_sn1_ver_e.sql:null:a6a53be1f7094a63aae3580f9cec13e6dffb1d22:create

create index halodb.idx_whodd_c_med_prod_drn_sn1_ver_e on
    halodb.whodd_c_med_prod (
        drug_record_num,
        seq_num1,
        whodd_c_version_id,
        entity_id
    );

