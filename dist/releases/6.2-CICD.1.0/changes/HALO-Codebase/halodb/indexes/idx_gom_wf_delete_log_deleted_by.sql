-- liquibase formatted sql
-- changeset HALODB:1764329147263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_delete_log_deleted_by.sql:null:06906458f5841083dddedc79f992d8dc83e8090b:create

create index halodb.idx_gom_wf_delete_log_deleted_by on
    halodb.gom_wf_delete_log (
        deleted_by
    );

