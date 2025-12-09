-- liquibase formatted sql
-- changeset HALODB:1764329150477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_master_cv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_master_cv.sql:null:52eb6b23c0565e000fd9d81e219c552929e80a7f:create

create index halodb.idx_gpm_master_cv on
    halodb.gom_process_master (
        master_id,
        current_revision
    );

