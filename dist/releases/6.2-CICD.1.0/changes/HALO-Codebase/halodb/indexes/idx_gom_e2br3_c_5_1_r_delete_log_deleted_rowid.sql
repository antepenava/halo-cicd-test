-- liquibase formatted sql
-- changeset HALODB:1764329118185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_delete_log_deleted_rowid.sql:null:28d808a3d142c86307fd9ad4239990cbfda476b0:create

create index halodb.idx_gom_e2br3_c_5_1_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_c_5_1_r_delete_log (
        deleted_rowid
    );

