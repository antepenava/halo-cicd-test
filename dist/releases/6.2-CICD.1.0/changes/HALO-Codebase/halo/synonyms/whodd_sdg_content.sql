-- liquibase formatted sql
-- changeset HALO:1764329008592 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_content.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_content.sql:null:42753467fee1b6c9d4d4bead9b19b2e07b2c084a:create

create or replace editionable synonym halo.whodd_sdg_content for halodb.vw_whodd_sdg_content;

