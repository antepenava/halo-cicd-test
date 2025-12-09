-- liquibase formatted sql
-- changeset HALODB:1764329257749 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_ingredients_drg_rec_num_sn12_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_ingredients_drg_rec_num_sn12_lang_e.sql:null:aaa1e2ab4a9416aacc7f326d977732462edb1d11:create

create index halodb.idx_whodd_b_ingredients_drg_rec_num_sn12_lang_e on
    halodb.whodd_b_ingredients (
        drug_record_number,
        seq_num1,
        seq_num2,
        language_code,
        entity_id
    );

