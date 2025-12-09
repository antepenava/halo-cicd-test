-- liquibase formatted sql
-- changeset HALODB:1764329140768 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_rmd_x_rmm_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_rmd_x_rmm_entity_id.sql:null:eb66754120f83c346a43cc486b0fa58ef0fa0b7d:create

create index halodb.idx_gom_rmd_x_rmm_entity_id on
    halodb.gom_rmd_x_rmm (
        entity_id
    );

