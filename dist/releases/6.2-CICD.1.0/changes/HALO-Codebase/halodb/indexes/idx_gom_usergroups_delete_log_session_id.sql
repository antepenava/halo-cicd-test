-- liquibase formatted sql
-- changeset HALODB:1764329146141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_delete_log_session_id.sql:null:ddf53338b0b6983c51c17991fbe7fb7f5f54f1ac:create

create index halodb.idx_gom_usergroups_delete_log_session_id on
    halodb.gom_usergroups_delete_log (
        session_id
    );

