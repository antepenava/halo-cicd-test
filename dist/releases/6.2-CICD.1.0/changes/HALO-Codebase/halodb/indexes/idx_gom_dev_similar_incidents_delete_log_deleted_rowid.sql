-- liquibase formatted sql
-- changeset HALODB:1764329114294 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_dev_similar_incidents_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_dev_similar_incidents_delete_log_deleted_rowid.sql:null:a42e20ef5cbf607dfc1e78c02175fb32903bf422:create

create index halodb.idx_gom_dev_similar_incidents_delete_log_deleted_rowid on
    halodb.gom_dev_similar_incidents_delete_log (
        deleted_rowid
    );

