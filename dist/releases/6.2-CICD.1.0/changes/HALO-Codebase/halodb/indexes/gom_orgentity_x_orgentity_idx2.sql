-- liquibase formatted sql
-- changeset HALODB:1764329097124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_orgentity_x_orgentity_idx2.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_orgentity_x_orgentity_idx2.sql:null:5dd12ba28ed3d448f442d32c67ec3daa3b5a56be:create

create index halodb.gom_orgentity_x_orgentity_idx2 on
    halodb.gom_orgentity_x_orgentity (
        oxo_orgentity_linked_id
    );

