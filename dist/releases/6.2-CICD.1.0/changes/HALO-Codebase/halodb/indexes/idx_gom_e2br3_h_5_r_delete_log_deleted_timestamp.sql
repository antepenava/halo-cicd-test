-- liquibase formatted sql
-- changeset HALODB:1764329127804 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_delete_log_deleted_timestamp.sql:null:707b2ba7991d3b3c3fdcd31f1bfcb57d4e5d9387:create

create index halodb.idx_gom_e2br3_h_5_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_h_5_r_delete_log (
        deleted_timestamp
    );

