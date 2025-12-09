-- liquibase formatted sql
-- changeset HALO:1764328980055 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_actions_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_actions_load.sql:null:eb10bd0a2cf220a3168c2741aabd4621104e6bbf:create

create or replace editionable synonym halo.gom_wf_task_actions_load for halodb.vw_gom_wf_task_actions_load;

