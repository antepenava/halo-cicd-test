-- liquibase formatted sql
-- changeset HALO:1764328980559 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_tasks_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_tasks_load.sql:null:39deb5ad7ba338eb35231173492fcea0be4982bc:create

create or replace editionable synonym halo.gom_wf_tasks_load for halodb.vw_gom_wf_tasks_load;

