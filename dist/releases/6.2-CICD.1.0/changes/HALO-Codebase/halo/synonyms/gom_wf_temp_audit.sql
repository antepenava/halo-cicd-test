-- liquibase formatted sql
-- changeset HALO:1764328980696 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_temp_audit.sql:null:edd5f2bc16800cbb08a6ec14338f9bd989ed10f4:create

create or replace editionable synonym halo.gom_wf_temp_audit for halodb.vw_gom_wf_temp_audit;

