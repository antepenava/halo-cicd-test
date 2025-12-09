-- liquibase formatted sql
-- changeset HALODB:1764329140897 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_territory_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_territory_delete_log_deleted_by.sql:null:2027558a846c6d24be7fc55d733bc9c2697ec087:create

create index halodb.idx_gom_rmd_x_territory_delete_log_deleted_by on
    halodb.gom_rmd_x_territory_delete_log (
        deleted_by
    );

