-- liquibase formatted sql
-- changeset HALODB:1764329104400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_glp_linked_revision.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_glp_linked_revision.sql:null:e45c3db138cdc4fcb3c3ef7063a75fd6de228e27:create

create index halodb.idx_glp_linked_revision on
    halodb.gom_linked_products (
        linked_revision
    );

