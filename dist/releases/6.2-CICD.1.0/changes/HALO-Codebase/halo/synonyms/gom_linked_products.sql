-- liquibase formatted sql
-- changeset HALO:1764328971760 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_linked_products.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_linked_products.sql:null:ad8354f607e56e6675c3786bd649ea29b4e2e7d8:create

create or replace editionable synonym halo.gom_linked_products for halodb.vw_gom_linked_products;

