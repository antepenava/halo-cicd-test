-- liquibase formatted sql
-- changeset HALO:1764328976407 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_rms_x_product.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_rms_x_product.sql:null:33ac5ad97f3172794da5a711a5bfc5663319e319:create

create or replace editionable synonym halo.gom_rms_x_product for halodb.vw_gom_rms_x_product;

