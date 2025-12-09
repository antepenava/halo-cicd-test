-- liquibase formatted sql
-- changeset HALODB:1764329114371 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_similar_incidents_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_similar_incidents_delete_log_deleted_timestamp.sql:null:901234ce131da9e4125f3074f73031f8370d938a:create

create index halodb.idx_gom_dev_similar_incidents_delete_log_deleted_timestamp on
    halodb.gom_dev_similar_incidents_delete_log (
        deleted_timestamp
    );

