-- liquibase formatted sql
-- changeset HALODB:1764329253199 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_whodd_b_atc_clas_drg_rec_num_sn12_lang_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_whodd_b_atc_clas_drg_rec_num_sn12_lang_e.sql:null:2d6c226e1bef35059a02d17a77e9d85d57d4b80d:create

create index halodb.idx_whodd_b_atc_clas_drg_rec_num_sn12_lang_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        seq_num1,
        seq_num2,
        atc_code,
        language_code,
        entity_id
    );

