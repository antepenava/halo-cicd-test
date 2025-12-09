-- liquibase formatted sql
-- changeset HALODB:1764329114231 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_similar_incidents_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_similar_incidents_delete_log_deleted_by.sql:null:c9faf26f281ef825075811f3d0f9b69cb0a8faf7:create

create index halodb.idx_gom_dev_similar_incidents_delete_log_deleted_by on
    halodb.gom_dev_similar_incidents_delete_log (
        deleted_by
    );

