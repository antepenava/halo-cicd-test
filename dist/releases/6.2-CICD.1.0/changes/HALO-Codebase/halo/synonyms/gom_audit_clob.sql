-- liquibase formatted sql
-- changeset HALO:1764328962586 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_audit_clob.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_audit_clob.sql:null:4fec89324f4a7a012308530b5126605676d70dc7:create

create or replace editionable synonym halo.gom_audit_clob for halodb.vw_gom_audit_clob;

