-- liquibase formatted sql
-- changeset HALODB:1764329119565 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_delete_log_deleted_by.sql:null:c493ffd143c495eccbf9a9288479e75dfea3f47b:create

create index halodb.idx_gom_e2br3_d_10_8_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_10_8_r_delete_log (
        deleted_by
    );

