-- liquibase formatted sql
-- changeset HALO:1764324644296 stripComments:false  logicalFilePath:HALO-Codebase\halo\object_grants\object_grants_as_grantor.halo.sequence.gom_orgentity_x_product_seq.sql
-- sqlcl_snapshot src/database/halo/object_grants/object_grants_as_grantor.halo.sequence.gom_orgentity_x_product_seq.sql:null:fda1a53c52498a5b36327c063f56264237d98929:create

grant alter on halo.gom_orgentity_x_product_seq to halodb;

grant select on halo.gom_orgentity_x_product_seq to halodb;

-- grant select on halo.gom_orgentity_x_product_seq to insiferoot;

