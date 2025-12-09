-- liquibase formatted sql
-- changeset HALODB:1764329211203 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_delete_log_entity_id.sql:null:2ae4797b14ff282aad4d37b49a4bf4322509f0a9:create

create index halodb.idx_mir_mfr_inv_code_choice_delete_log_entity_id on
    halodb.mir_mfr_inv_code_choice_delete_log (
        entity_id
    );

