-- liquibase formatted sql
-- changeset HALODB:1764329143963 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_template_parameters_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_template_parameters_delete_log_deleted_timestamp.sql:null:f791081f02446701adbb209d1859eb8c2a81eead:create

create index halodb.idx_gom_template_parameters_delete_log_deleted_timestamp on
    halodb.gom_template_parameters_delete_log (
        deleted_timestamp
    );

