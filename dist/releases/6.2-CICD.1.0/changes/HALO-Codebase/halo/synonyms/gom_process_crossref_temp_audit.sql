-- liquibase formatted sql
-- changeset HALO:1764328974446 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_process_crossref_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_process_crossref_temp_audit.sql:null:1cd58131e3acda1a33b3f66be64d9a48ea82bbdf:create

create or replace editionable synonym halo.gom_process_crossref_temp_audit for halodb.vw_gom_process_crossref_temp_audit;

