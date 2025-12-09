-- liquibase formatted sql
-- changeset HALO:1764329008521 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_cd.sql:null:bfc3bf47dcfa7dce4c022f09c40c1b404477705d:create

create or replace editionable synonym halo.whodd_sdg_cd for halodb.vw_whodd_sdg_cd;

