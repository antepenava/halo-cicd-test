-- liquibase formatted sql
-- changeset HALODB:1764329121593 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_2_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_2_r_delete_log_deleted_rowid.sql:null:0c55c2fac8aa12551ab3a35f90059f9acc0956c1:create

create index halodb.idx_gom_e2br3_d_9_2_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_d_9_2_r_delete_log (
        deleted_rowid
    );

