-- liquibase formatted sql
-- changeset HALODB:1764329104320 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_glp_linked_master_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_glp_linked_master_id.sql:null:1a122753e533924cebe1b4833c9d43a960603e70:create

create index halodb.idx_glp_linked_master_id on
    halodb.gom_linked_products (
        linked_master_id
    );

