-- liquibase formatted sql
-- changeset HALO:1764328980621 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_tasks_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_tasks_temp_audit.sql:null:bd483682658c34da512fc296a1971070920e238a:create

create or replace editionable synonym halo.gom_wf_tasks_temp_audit for halodb.vw_gom_wf_tasks_temp_audit;

