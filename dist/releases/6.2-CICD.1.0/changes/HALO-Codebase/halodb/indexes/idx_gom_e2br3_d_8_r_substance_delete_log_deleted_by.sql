-- liquibase formatted sql
-- changeset HALODB:1764329121174 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_delete_log_deleted_by.sql:null:4e075238ae45bd21aefb049db050b8a252156219:create

create index halodb.idx_gom_e2br3_d_8_r_substance_delete_log_deleted_by on
    halodb.gom_e2br3_d_8_r_substance_delete_log (
        deleted_by
    );

