-- liquibase formatted sql
-- changeset HALO:1764329008862 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_version.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_version.sql:null:f6d83600fd907aad125d87629a2586220cb9b6f2:create

create or replace editionable synonym halo.whodd_sdg_version for halodb.vw_whodd_sdg_version;

