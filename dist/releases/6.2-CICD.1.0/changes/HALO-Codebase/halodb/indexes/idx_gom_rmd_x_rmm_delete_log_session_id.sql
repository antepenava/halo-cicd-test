-- liquibase formatted sql
-- changeset HALODB:1764329140709 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_delete_log_session_id.sql:null:6604272ae6c1ce72c02cc463bad95ca5261b6fe2:create

create index halodb.idx_gom_rmd_x_rmm_delete_log_session_id on
    halodb.gom_rmd_x_rmm_delete_log (
        session_id
    );

