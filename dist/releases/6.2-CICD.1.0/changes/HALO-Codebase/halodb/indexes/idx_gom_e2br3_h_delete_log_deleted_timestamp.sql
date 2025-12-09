-- liquibase formatted sql
-- changeset HALODB:1764329128261 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_delete_log_deleted_timestamp.sql:null:b75b8735f8cf3eae7dc3e9f5ea76a9abdb5041ec:create

create index halodb.idx_gom_e2br3_h_delete_log_deleted_timestamp on
    halodb.gom_e2br3_h_delete_log (
        deleted_timestamp
    );

