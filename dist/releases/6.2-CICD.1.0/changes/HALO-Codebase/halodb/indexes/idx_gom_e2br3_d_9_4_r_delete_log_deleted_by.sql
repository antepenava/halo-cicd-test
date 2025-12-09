-- liquibase formatted sql
-- changeset HALODB:1764329121904 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_9_4_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_9_4_r_delete_log_deleted_by.sql:null:0179fff198b89a7874e1d08f7899b772ff171c7d:create

create index halodb.idx_gom_e2br3_d_9_4_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_9_4_r_delete_log (
        deleted_by
    );

