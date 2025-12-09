-- liquibase formatted sql
-- changeset HALO:1764329006292 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\whodd_c_substance_cd.sql
-- sqlcl_snapshot src/database/halo/synonyms/whodd_c_substance_cd.sql:null:94e02435a7784c8734dd06c51d83d82762c1ac3f:create

create or replace editionable synonym halo.whodd_c_substance_cd for halodb.vw_whodd_c_substance_cd;

