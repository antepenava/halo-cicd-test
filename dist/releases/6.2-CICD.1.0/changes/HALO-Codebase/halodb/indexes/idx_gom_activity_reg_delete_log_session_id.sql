-- liquibase formatted sql
-- changeset HALODB:1764329107478 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_activity_reg_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_activity_reg_delete_log_session_id.sql:null:f10e6c65127494eb9e6c85909a3b7e95901975f4:create

create index halodb.idx_gom_activity_reg_delete_log_session_id on
    halodb.gom_activity_reg_delete_log (
        session_id
    );

