-- liquibase formatted sql
-- changeset HALODB:1764329255481 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_cd_drn_sn12_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_cd_drn_sn12_e.sql:null:6aafd4116292254d4ceb81b9e88b26e4f6373dac:create

create index halodb.idx_whodd_b_drug_dict_cd_drn_sn12_e on
    halodb.whodd_b_drug_dict_cd (
        drug_record_number,
        seq_num1,
        seq_num2,
        entity_id
    );

