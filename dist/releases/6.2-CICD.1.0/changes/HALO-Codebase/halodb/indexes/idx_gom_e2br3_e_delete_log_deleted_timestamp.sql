-- liquibase formatted sql
-- changeset HALODB:1764329122819 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_delete_log_deleted_timestamp.sql:null:9731bcd87b444312709843af0139aaa6aa508964:create

create index halodb.idx_gom_e2br3_e_delete_log_deleted_timestamp on
    halodb.gom_e2br3_e_delete_log (
        deleted_timestamp
    );

