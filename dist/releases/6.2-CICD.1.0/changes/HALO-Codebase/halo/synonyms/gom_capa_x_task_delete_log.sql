-- liquibase formatted sql
-- changeset HALO:1764328963025 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_capa_x_task_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_capa_x_task_delete_log.sql:null:3126b23095f79986d0dd81174bae83b4d6d0ff88:create

create or replace editionable synonym halo.gom_capa_x_task_delete_log for halodb.vw_gom_capa_x_task_delete_log;

