-- liquibase formatted sql
-- changeset HALODB:1764329146616 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_users_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_users_delete_log_session_id.sql:null:20866e9aaa421475bb48a4f1d38368a06d061276:create

create index halodb.idx_gom_users_delete_log_session_id on
    halodb.gom_users_delete_log (
        session_id
    );

