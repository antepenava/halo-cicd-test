-- liquibase formatted sql
-- changeset HALODB:1764329259097 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_drn_sn12_kr_code_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_drn_sn12_kr_code_ver_e.sql:null:c92f390cff14efcb40db0d26d88d91c09ef708b5:create

create unique index halodb.idx_whodd_b_link_kr_mpid_drn_sn12_kr_code_ver_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        seq_num1,
        seq_num2,
        kr_std_prod_code,
        whodd_b_link_korea_version_id,
        entity_id
    );

