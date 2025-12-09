-- liquibase formatted sql
-- changeset HALO:1764328962518 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_audit_chars.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_audit_chars.sql:null:0b8aaa351d9ca2c0f2c31bdeaaf312d81fdcc55f:create

create or replace editionable synonym halo.gom_audit_chars for halodb.vw_gom_audit_chars;

