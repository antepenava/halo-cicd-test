-- liquibase formatted sql
-- changeset HALO:1764329008734 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_scope_lx.sql:null:3421527329634a75ecc411f67baae73d1744176b:create

create or replace editionable synonym halo.whodd_sdg_scope_lx for halodb.vw_whodd_sdg_scope_lx;

