-- liquibase formatted sql
-- changeset HALODB:1764329119964 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_by.sql:null:eee99db2aa04e8c412c3eda295926732bfb1ef12:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_deleted_by on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        deleted_by
    );

