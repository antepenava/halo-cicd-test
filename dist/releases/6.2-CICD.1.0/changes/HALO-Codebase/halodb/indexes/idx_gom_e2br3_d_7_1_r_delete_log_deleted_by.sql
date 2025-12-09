-- liquibase formatted sql
-- changeset HALODB:1764329120358 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_7_1_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_7_1_r_delete_log_deleted_by.sql:null:d6a7e063ae6553f68c5ef170062936445fc5164a:create

create index halodb.idx_gom_e2br3_d_7_1_r_delete_log_deleted_by on
    halodb.gom_e2br3_d_7_1_r_delete_log (
        deleted_by
    );

