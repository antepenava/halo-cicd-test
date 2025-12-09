-- liquibase formatted sql
-- changeset HALODB:1764329120415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_7_1_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_7_1_r_delete_log_deleted_rowid.sql:null:134c153936fc90e2a8d35176945971f65befe480:create

create index halodb.idx_gom_e2br3_d_7_1_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_7_1_r_delete_log (
        deleted_rowid
    );

