-- liquibase formatted sql
-- changeset HALODB:1764329108867 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_attachment_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_attachment_delete_log_session_id.sql:null:64660be9f70896d2a229582b106057a24edcb21b:create

create index halodb.idx_gom_attachment_delete_log_session_id on
    halodb.gom_attachment_delete_log (
        session_id
    );

