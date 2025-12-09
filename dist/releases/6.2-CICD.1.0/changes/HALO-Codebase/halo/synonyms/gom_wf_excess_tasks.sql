-- liquibase formatted sql
-- changeset HALO:1764328979764 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_excess_tasks.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_excess_tasks.sql:null:579f50be36217bc2aee4f7fac0293e0c3150b98f:create

create or replace editionable synonym halo.gom_wf_excess_tasks for halodb.vw_gom_wf_excess_tasks;

