-- liquibase formatted sql
-- changeset HALO:1764329005512 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_pharma_prod_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_pharma_prod_cd.sql:null:422ba8d66d260c0022bac06818ab45afef815e13:create

create or replace editionable synonym halo.whodd_c_pharma_prod_cd for halodb.vw_whodd_c_pharma_prod_cd;

