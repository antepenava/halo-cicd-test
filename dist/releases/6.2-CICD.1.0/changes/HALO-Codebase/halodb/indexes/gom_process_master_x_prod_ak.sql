-- liquibase formatted sql
-- changeset HALODB:1764329098309 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\gom_process_master_x_prod_ak.sql
-- sqlcl_snapshot src/database/halodb/indexes/gom_process_master_x_prod_ak.sql:null:4522d8562f04cf5ac81ec5bb2076f471b978024f:create

create index halodb.gom_process_master_x_prod_ak on
    halodb.gom_process_master_x_product (
        gxp_master_id,
        gxp_revision
    );

