-- liquibase formatted sql
-- changeset HALODB:1764329122419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_delete_log_deleted_timestamp.sql:null:d30269c0166bfda5f2a8b48a209c6fad1c63f44c:create

create index halodb.idx_gom_e2br3_d_delete_log_deleted_timestamp on
    halodb.gom_e2br3_d_delete_log (
        deleted_timestamp
    );

