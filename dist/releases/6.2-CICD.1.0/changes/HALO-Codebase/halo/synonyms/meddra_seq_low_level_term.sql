-- liquibase formatted sql
-- changeset HALO:1764328986193 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_low_level_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_low_level_term.sql:null:7323a07b5ea3df385a9aacf6396127d98ad5e450:create

create or replace editionable synonym halo.meddra_seq_low_level_term for halodb.vw_meddra_seq_low_level_term;

