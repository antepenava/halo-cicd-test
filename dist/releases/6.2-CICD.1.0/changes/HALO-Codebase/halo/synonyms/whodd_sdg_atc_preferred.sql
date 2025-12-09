-- liquibase formatted sql
-- changeset HALO:1764329008379 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_atc_preferred.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_atc_preferred.sql:null:9ff3327a4326677d5b26cdfc2e3d7ed0b544c490:create

create or replace editionable synonym halo.whodd_sdg_atc_preferred for halodb.vw_whodd_sdg_atc_preferred;

