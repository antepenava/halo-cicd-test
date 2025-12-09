-- liquibase formatted sql
-- changeset HALODB:1764329145187 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_delete_log_session_id.sql:null:1fd52eea89b0e757ea7df6854f9df1e36b45ad75:create

create index halodb.idx_gom_user_other_organizations_delete_log_session_id on
    halodb.gom_user_other_organizations_delete_log (
        session_id
    );

