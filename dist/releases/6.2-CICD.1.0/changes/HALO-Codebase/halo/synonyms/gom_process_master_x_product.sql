-- liquibase formatted sql
-- changeset HALO:1764328975116 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_master_x_product.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_master_x_product.sql:null:16406ec99db1f4d24fc3ed710eceff4d401bc360:create

create or replace editionable synonym halo.gom_process_master_x_product for halodb.vw_gom_process_master_x_product;

