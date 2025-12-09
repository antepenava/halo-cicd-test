-- liquibase formatted sql
-- changeset HALO:1764328979695 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_wf_delete_log.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_wf_delete_log.sql:null:0c6489238f710c4c5267cdbe85939eff2377d37d:create

create or replace editionable synonym halo.gom_wf_delete_log for halodb.vw_gom_wf_delete_log;

