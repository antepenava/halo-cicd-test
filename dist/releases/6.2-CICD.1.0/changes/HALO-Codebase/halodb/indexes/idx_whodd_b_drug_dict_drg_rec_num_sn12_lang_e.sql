-- liquibase formatted sql
-- changeset HALODB:1764329256017 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_drug_dict_drg_rec_num_sn12_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_drug_dict_drg_rec_num_sn12_lang_e.sql:null:3e0646402af64bfeaf4f58d26fe52352e7c1f9ce:create

create index halodb.idx_whodd_b_drug_dict_drg_rec_num_sn12_lang_e on
    halodb.whodd_b_drug_dict (
        drug_record_number,
        seq_num1,
        seq_num2,
        language_code,
        entity_id
    );

