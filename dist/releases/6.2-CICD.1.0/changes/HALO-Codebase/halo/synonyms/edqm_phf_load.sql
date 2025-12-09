-- liquibase formatted sql
-- changeset HALO:1764328960415 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\edqm_phf_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/edqm_phf_load.sql:null:167d0e61c7b692c933a3be6f9ca40f8cfdcc613c:create

create or replace editionable synonym halo.edqm_phf_load for halodb.vw_edqm_phf_load;

