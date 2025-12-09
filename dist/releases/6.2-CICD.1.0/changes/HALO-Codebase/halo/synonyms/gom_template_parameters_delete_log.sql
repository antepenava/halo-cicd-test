-- liquibase formatted sql
-- changeset HALO:1764328977646 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_template_parameters_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_template_parameters_delete_log.sql:null:19e84f731eaa4afffa3be6fb2eb9d29f1132cb19:create

create or replace editionable synonym halo.gom_template_parameters_delete_log for halodb.vw_gom_template_parameters_delete_log;

