-- liquibase formatted sql
-- changeset HALODB:1764329211367 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mir_mfr_inv_code_choice_mfr_inv_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mir_mfr_inv_code_choice_mfr_inv_fk.sql:null:4da203aa260489fbb66dc3460c17c4373c97594c:create

create index halodb.idx_mir_mfr_inv_code_choice_mfr_inv_fk on
    halodb.mir_mfr_inv_code_choice (
        mir_mfr_investigation_id
    );

