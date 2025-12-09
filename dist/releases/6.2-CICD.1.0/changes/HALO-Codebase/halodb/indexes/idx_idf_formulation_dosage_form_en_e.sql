-- liquibase formatted sql
-- changeset HALODB:1764329168396 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_formulation_dosage_form_en_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_formulation_dosage_form_en_e.sql:null:f07f6486acfe77fff4d802427c28ed75d104fdd1:create

create index halodb.idx_idf_formulation_dosage_form_en_e on
    halodb.idf_formulation (
        dosage_form_en,
        entity_id
    );

