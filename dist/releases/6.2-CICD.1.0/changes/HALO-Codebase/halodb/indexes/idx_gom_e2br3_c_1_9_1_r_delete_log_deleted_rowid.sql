-- liquibase formatted sql
-- changeset HALODB:1764329117048 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_rowid.sql:null:9412843fee273853e48848561f947aaa2a6802fb:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_1_9_1_r_delete_log (
        deleted_rowid
    );

