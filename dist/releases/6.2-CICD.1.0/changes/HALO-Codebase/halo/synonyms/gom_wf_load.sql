-- liquibase formatted sql
-- changeset HALO:1764328979834 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_load.sql:null:1002e4ebcda2f58b64e9d3acaded5b82dbb69074:create

create or replace editionable synonym halo.gom_wf_load for halodb.vw_gom_wf_load;

