-- liquibase formatted sql
-- changeset HALO:1764329008452 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_atc_preferred_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_atc_preferred_cd.sql:null:cf8c7d6ce5beb33934ab5e3fa66a7944e118cc86:create

create or replace editionable synonym halo.whodd_sdg_atc_preferred_cd for halodb.vw_whodd_sdg_atc_preferred_cd;

