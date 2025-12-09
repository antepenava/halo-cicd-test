-- liquibase formatted sql
-- changeset HALODB:1764329116994 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_by.sql:null:7ddd0c08681a49049ea108a58b5274098bb00035:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_1_9_1_r_delete_log (
        deleted_by
    );

