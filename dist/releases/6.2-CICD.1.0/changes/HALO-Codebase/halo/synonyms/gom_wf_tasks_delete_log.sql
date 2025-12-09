-- liquibase formatted sql
-- changeset HALO:1764328980488 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_tasks_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_tasks_delete_log.sql:null:653fba0f5574c601c7882a70c9f54558c3b436e6:create

create or replace editionable synonym halo.gom_wf_tasks_delete_log for halodb.vw_gom_wf_tasks_delete_log;

