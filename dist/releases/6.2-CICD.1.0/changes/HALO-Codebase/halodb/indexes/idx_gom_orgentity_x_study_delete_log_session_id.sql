-- liquibase formatted sql
-- changeset HALODB:1764329135261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_delete_log_session_id.sql:null:890e1a303560c7f93d04cc17acfe4db8be3be42b:create

create index halodb.idx_gom_orgentity_x_study_delete_log_session_id on
    halodb.gom_orgentity_x_study_delete_log (
        session_id
    );

