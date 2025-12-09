-- liquibase formatted sql
-- changeset HALODB:1764329118666 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_delete_log_deleted_timestamp.sql:null:d6db99a719a1e21b10c77e790e5fb25d854cf7dd:create

create index halodb.idx_gom_e2br3_c_delete_log_deleted_timestamp on
    halodb.gom_e2br3_c_delete_log (
        deleted_timestamp
    );

