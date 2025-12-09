-- liquibase formatted sql
-- changeset HALO:1764328977292 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_study_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_study_delete_log.sql:null:7d4f6135986e87cd21c54316f5a10fecfe7cff95:create

create or replace editionable synonym halo.gom_study_delete_log for halodb.vw_gom_study_delete_log;

