-- liquibase formatted sql
-- changeset HALO:1764329008661 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_sdg_content_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_sdg_content_cd.sql:null:3fe751a116406f99f47b61d0ead14b0c0395f930:create

create or replace editionable synonym halo.whodd_sdg_content_cd for halodb.vw_whodd_sdg_content_cd;

