-- liquibase formatted sql
-- changeset HALO:1764328972458 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_lv_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_lv_temp_audit.sql:null:f312b18e8053420601c699a7731e9942b7466ee4:create

create or replace editionable synonym halo.gom_lv_temp_audit for halodb.vw_gom_lv_temp_audit;

