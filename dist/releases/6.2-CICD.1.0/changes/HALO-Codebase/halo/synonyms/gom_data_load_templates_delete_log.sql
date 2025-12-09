-- liquibase formatted sql
-- changeset HALO:1764328964285 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_data_load_templates_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_data_load_templates_delete_log.sql:null:7d8a570764acc6a598b47b6f75d8c516e5df91e9:create

create or replace editionable synonym halo.gom_data_load_templates_delete_log for halodb.vw_gom_data_load_templates_delete_log;

