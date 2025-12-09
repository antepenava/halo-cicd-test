-- liquibase formatted sql
-- changeset HALODB:1764329117734 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_4_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_4_r_delete_log_deleted_by.sql:null:a3d01eb2a880f22bd08bac3b794e445b8f2c127e:create

create index halodb.idx_gom_e2br3_c_4_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_4_r_delete_log (
        deleted_by
    );

