-- liquibase formatted sql
-- changeset HALODB:1764329116567 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_by.sql:null:5bbb2dfc38ba41768aabf9472239f3b6d0f256a5:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        deleted_by
    );

