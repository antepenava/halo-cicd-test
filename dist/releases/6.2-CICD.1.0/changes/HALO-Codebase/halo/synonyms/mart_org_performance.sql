-- liquibase formatted sql
-- changeset HALO:1764328983923 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\mart_org_performance.sql
-- sqlcl_snapshot src/database/halo/synonyms/mart_org_performance.sql:null:d3e71bca8ecbea7d2951bc0ece73a0db8d65563f:create

create or replace editionable synonym halo.mart_org_performance for halodb.vw_mart_org_performance;

