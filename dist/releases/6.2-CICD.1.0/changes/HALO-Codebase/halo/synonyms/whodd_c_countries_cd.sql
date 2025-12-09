-- liquibase formatted sql
-- changeset HALO:1764329004383 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_countries_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_countries_cd.sql:null:c8537c619a7a8e01209fe025a1898b047f706994:create

create or replace editionable synonym halo.whodd_c_countries_cd for halodb.vw_whodd_c_countries_cd;

