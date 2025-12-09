-- liquibase formatted sql
-- changeset HALODB:1764329168339 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idf_formulation_dosage_form_code_e.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idf_formulation_dosage_form_code_e.sql:null:88cf7ab92c94e98b7300545789545ee080346251:create

create index halodb.idx_idf_formulation_dosage_form_code_e on
    halodb.idf_formulation (
        dosage_form_code,
        entity_id
    );

