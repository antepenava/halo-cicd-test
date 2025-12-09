-- liquibase formatted sql
-- changeset HALO:1764328983051 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\import_trials_temp_audit.sql
-- sqlcl_snapshot src/database/halo/synonyms/import_trials_temp_audit.sql:null:60d07fcb5caeda415e76e93af185a1210eccf097:create

create or replace editionable synonym halo.import_trials_temp_audit for halodb.vw_import_trials_temp_audit;

