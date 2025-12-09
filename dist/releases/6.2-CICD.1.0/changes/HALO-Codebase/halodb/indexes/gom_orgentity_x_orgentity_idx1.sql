-- liquibase formatted sql
-- changeset HALODB:1764329097049 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_orgentity_x_orgentity_idx1.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_orgentity_x_orgentity_idx1.sql:null:32bf029f4847c38a434093c379272e10bd1e02bf:create

create index halodb.gom_orgentity_x_orgentity_idx1 on
    halodb.gom_orgentity_x_orgentity (
        oxo_orgentity_id,
        oxo_orgentity_revision
    );

