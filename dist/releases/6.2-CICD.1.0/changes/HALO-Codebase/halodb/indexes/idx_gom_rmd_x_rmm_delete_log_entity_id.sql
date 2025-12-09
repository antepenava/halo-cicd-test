-- liquibase formatted sql
-- changeset HALODB:1764329140637 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_delete_log_entity_id.sql:null:ab9ed7835b42c8d97894ce754f8282b1d41544da:create

create index halodb.idx_gom_rmd_x_rmm_delete_log_entity_id on
    halodb.gom_rmd_x_rmm_delete_log (
        entity_id
    );

