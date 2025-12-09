-- liquibase formatted sql
-- changeset HALODB:1764329118131 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_5_1_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_5_1_r_delete_log_deleted_by.sql:null:22442486f0fce12c4390a381e1e1da3c1981be1e:create

create index halodb.idx_gom_e2br3_c_5_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_5_1_r_delete_log (
        deleted_by
    );

