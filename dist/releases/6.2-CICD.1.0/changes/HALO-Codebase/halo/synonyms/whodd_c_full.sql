-- liquibase formatted sql
-- changeset HALO:1764329004448 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_full.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_full.sql:null:259c729a088590b2a802285ccc890ab60f2dd97a:create

create or replace editionable synonym halo.whodd_c_full for halodb.vw_whodd_c_full;

