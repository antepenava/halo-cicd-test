-- liquibase formatted sql
-- changeset HALODB:1764329150698 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gpm_mr_cv.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gpm_mr_cv.sql:null:c39bb4e0dedfb42492e08029557ca951b66ac981:create

create unique index halodb.idx_gpm_mr_cv on
    halodb.gom_process_master (
        master_id,
        revision,
        current_revision
    );

