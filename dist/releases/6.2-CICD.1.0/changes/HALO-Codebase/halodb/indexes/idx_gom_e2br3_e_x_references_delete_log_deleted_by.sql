-- liquibase formatted sql
-- changeset HALODB:1764329123110 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_deleted_by.sql:null:87af0646d47df20e65586d5da05df2ecf3b56874:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_deleted_by on
    halodb.gom_e2br3_e_x_references_delete_log (
        deleted_by
    );

