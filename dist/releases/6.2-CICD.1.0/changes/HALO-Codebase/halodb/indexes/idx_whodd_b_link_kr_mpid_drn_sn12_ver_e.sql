-- liquibase formatted sql
-- changeset HALODB:1764329259151 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_drn_sn12_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_drn_sn12_ver_e.sql:null:5099d2e31a8997a9eaed1610a2fc83bd49d9d6fe:create

create index halodb.idx_whodd_b_link_kr_mpid_drn_sn12_ver_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        seq_num1,
        seq_num2,
        whodd_b_link_korea_version_id,
        entity_id
    );

