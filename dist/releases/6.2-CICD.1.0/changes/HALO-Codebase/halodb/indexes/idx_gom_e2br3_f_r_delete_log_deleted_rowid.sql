-- liquibase formatted sql
-- changeset HALODB:1764329123571 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_delete_log_deleted_rowid.sql:null:06003f269a2fe28d7063772e509dbcaf44fd8513:create

create index halodb.idx_gom_e2br3_f_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_f_r_delete_log (
        deleted_rowid
    );

