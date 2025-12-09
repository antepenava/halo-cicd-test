-- liquibase formatted sql
-- changeset HALODB:1764329120781 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_delete_log_deleted_by.sql:null:f456e01dff79635f89a9d61f2f79140504ac91ed:create

create index halodb.idx_gom_e2br3_d_8_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_8_r_delete_log (
        deleted_by
    );

