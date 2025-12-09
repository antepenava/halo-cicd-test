-- liquibase formatted sql
-- changeset HALO:1764328980128 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_task_instance.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_task_instance.sql:null:548cbca8311261c43c0dd5c8faa8e2a49458a515:create

create or replace editionable synonym halo.gom_wf_task_instance for halodb.vw_gom_wf_task_instance;

