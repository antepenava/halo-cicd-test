-- liquibase formatted sql
-- changeset HALODB:1764329134718 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_delete_log_deleted_timestamp.sql:null:f3740102cc2607ca11eeabe2005ccd934e4b3d30:create

create index halodb.idx_gom_orgentity_x_orgentity_delete_log_deleted_timestamp on
    halodb.gom_orgentity_x_orgentity_delete_log (
        deleted_timestamp
    );

