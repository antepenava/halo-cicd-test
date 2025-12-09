-- liquibase formatted sql
-- changeset HALO:1764328980417 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_tasks.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_tasks.sql:null:e8bc402dd72e18e20de1ea03482bc7b81be1350d:create

create or replace editionable synonym halo.gom_wf_tasks for halodb.vw_gom_wf_tasks;

