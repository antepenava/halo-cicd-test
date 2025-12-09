-- liquibase formatted sql
-- changeset HALODB:1764329147010 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_in_groups_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_in_groups_delete_log_session_id.sql:null:aa395641e61c3ba5afaa9f7a145e87c27c931cbb:create

create index halodb.idx_gom_users_in_groups_delete_log_session_id on
    halodb.gom_users_in_groups_delete_log (
        session_id
    );

