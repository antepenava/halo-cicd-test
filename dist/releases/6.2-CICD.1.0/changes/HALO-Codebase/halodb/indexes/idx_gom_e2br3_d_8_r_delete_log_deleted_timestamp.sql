-- liquibase formatted sql
-- changeset HALODB:1764329120905 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_delete_log_deleted_timestamp.sql:null:b239fbbdcddbfbe187c52c3fd73d1f652cc7c9f9:create

create index halodb.idx_gom_e2br3_d_8_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_8_r_delete_log (
        deleted_timestamp
    );

