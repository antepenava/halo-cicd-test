-- liquibase formatted sql
-- changeset HALO:1764328979905 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_actions.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_actions.sql:null:45f18964f9dd09ceb32f5474f6f0d1fc231667e8:create

create or replace editionable synonym halo.gom_wf_task_actions for halodb.vw_gom_wf_task_actions;

