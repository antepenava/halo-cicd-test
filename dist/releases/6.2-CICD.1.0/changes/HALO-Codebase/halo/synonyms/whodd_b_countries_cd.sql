-- liquibase formatted sql
-- changeset HALO:1764329002998 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_b_countries_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_b_countries_cd.sql:null:6185667e5ac0b002bb6dfe7d909f67a57d47aed3:create

create or replace editionable synonym halo.whodd_b_countries_cd for halodb.vw_whodd_b_countries_cd;

