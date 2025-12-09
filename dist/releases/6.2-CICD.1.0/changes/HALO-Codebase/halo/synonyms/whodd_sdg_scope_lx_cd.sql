-- liquibase formatted sql
-- changeset HALO:1764329008799 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_scope_lx_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_scope_lx_cd.sql:null:0d0b0d26e03c837c99070057256cdc92d29d2a83:create

create or replace editionable synonym halo.whodd_sdg_scope_lx_cd for halodb.vw_whodd_sdg_scope_lx_cd;

