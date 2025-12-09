-- liquibase formatted sql
-- changeset HALODB:1764329143825 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_delete_log_deleted_by.sql:null:f51dd2fb2f2d88d9fa7742f7ccb186816c85f217:create

create index halodb.idx_gom_template_parameters_delete_log_deleted_by on
    halodb.gom_template_parameters_delete_log (
        deleted_by
    );

