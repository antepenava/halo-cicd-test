-- liquibase formatted sql
-- changeset HALODB:1764329135133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_delete_log_deleted_timestamp.sql:null:8190ba08115cea2e683dc998a3ece42a09d9ec88:create

create index halodb.idx_gom_orgentity_x_study_delete_log_deleted_timestamp on
    halodb.gom_orgentity_x_study_delete_log (
        deleted_timestamp
    );

