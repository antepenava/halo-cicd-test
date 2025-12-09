-- liquibase formatted sql
-- changeset HALODB:1764329211311 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_entity_id.sql:null:cc37d037cbca84da7c86d41551cf9e714799a3d7:create

create index halodb.idx_mir_mfr_inv_code_choice_entity_id on
    halodb.mir_mfr_inv_code_choice (
        entity_id
    );

