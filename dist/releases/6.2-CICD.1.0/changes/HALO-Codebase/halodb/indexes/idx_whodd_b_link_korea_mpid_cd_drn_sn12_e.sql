-- liquibase formatted sql
-- changeset HALODB:1764329258208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_link_korea_mpid_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_link_korea_mpid_cd_drn_sn12_e.sql:null:2fae70192dddf4c8bf94992a567fe35e2e913695:create

create index halodb.idx_whodd_b_link_korea_mpid_cd_drn_sn12_e on
    halodb.whodd_b_link_korea_mpid_cd (
        drug_record_number,
        seq_num1,
        seq_num2,
        entity_id
    );

