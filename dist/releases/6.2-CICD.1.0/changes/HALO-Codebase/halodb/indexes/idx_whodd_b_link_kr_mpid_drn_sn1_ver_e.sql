-- liquibase formatted sql
-- changeset HALODB:1764329259207 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_kr_mpid_drn_sn1_ver_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_kr_mpid_drn_sn1_ver_e.sql:null:b69001bba814d02fc7e3a86a6416824b3344c139:create

create index halodb.idx_whodd_b_link_kr_mpid_drn_sn1_ver_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        seq_num1,
        whodd_b_link_korea_version_id,
        entity_id
    );

