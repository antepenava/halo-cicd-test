-- liquibase formatted sql
-- changeset HALO:1764328977849 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_templates_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_templates_delete_log.sql:null:7ceadbb3566d48c7b2251721ab05fb04680fa799:create

create or replace editionable synonym halo.gom_templates_delete_log for halodb.vw_gom_templates_delete_log;

