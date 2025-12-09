-- liquibase formatted sql
-- changeset HALODB:1764329127347 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_delete_log_deleted_timestamp.sql:null:90fa719a3082f2133190f51026d8cdfa72fcc39a:create

create index halodb.idx_gom_e2br3_h_3_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_h_3_r_delete_log (
        deleted_timestamp
    );

