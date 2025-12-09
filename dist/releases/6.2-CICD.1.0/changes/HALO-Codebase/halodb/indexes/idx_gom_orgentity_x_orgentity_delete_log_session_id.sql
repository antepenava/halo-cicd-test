-- liquibase formatted sql
-- changeset HALODB:1764329134826 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_delete_log_session_id.sql:null:5ecd759da5578fdf30dfcd78883e67d507f8f277:create

create index halodb.idx_gom_orgentity_x_orgentity_delete_log_session_id on
    halodb.gom_orgentity_x_orgentity_delete_log (
        session_id
    );

