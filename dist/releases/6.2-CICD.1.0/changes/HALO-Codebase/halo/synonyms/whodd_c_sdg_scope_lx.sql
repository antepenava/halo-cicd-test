-- liquibase formatted sql
-- changeset HALO:1764329006001 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_sdg_scope_lx.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_sdg_scope_lx.sql:null:99111f8520625262e73418a6fc14d861141b6763:create

create or replace editionable synonym halo.whodd_c_sdg_scope_lx for halodb.vw_whodd_sdg_scope_lx;

