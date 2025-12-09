-- liquibase formatted sql
-- changeset HALO:1764328973502 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_orgentities_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_orgentities_delete_log.sql:null:e3e74a6884fcfd794bd9b9539c2087fcae21b485:create

create or replace editionable synonym halo.gom_orgentities_delete_log for halodb.vw_gom_orgentities_delete_log;

