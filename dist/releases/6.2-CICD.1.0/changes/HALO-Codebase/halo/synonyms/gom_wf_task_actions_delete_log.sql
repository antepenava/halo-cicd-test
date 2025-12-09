-- liquibase formatted sql
-- changeset HALO:1764328979981 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_actions_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_actions_delete_log.sql:null:a7a61145f325f92f90d6a48c0115102cf4fe1f15:create

create or replace editionable synonym halo.gom_wf_task_actions_delete_log for halodb.vw_gom_wf_task_actions_delete_log;

