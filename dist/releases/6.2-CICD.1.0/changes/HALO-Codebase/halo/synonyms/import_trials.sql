-- liquibase formatted sql
-- changeset HALO:1764328982991 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\import_trials.sql
-- sqlcl_snapshot src/database/halo/synonyms/import_trials.sql:null:a5be820b55932f746ed539a1ba88b4917fbc5cd6:create

create or replace editionable synonym halo.import_trials for halodb.vw_import_trials;

