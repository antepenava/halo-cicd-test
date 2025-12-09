-- liquibase formatted sql
-- changeset HALODB:1764329106263 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_delete_log_deleted_timestamp.sql:null:575b52d3d7c4ddac6be79282ecf31b434f447590:create

create index halodb.idx_gmdn_term_delete_log_deleted_timestamp on
    halodb.gmdn_term_delete_log (
        deleted_timestamp
    );

