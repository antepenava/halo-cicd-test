-- liquibase formatted sql
-- changeset HALODB:1764329117403 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_delete_log_deleted_rowid.sql:null:9e8bb0d59c66c997d51b145e69de7caac75d01fd:create

create index halodb.idx_gom_e2br3_c_2_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_2_r_delete_log (
        deleted_rowid
    );

