-- liquibase formatted sql
-- changeset HALO:1764328986263 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_pref_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_pref_term.sql:null:192eddea59c45b9052a78b9aaf0204ef073fa46d:create

create or replace editionable synonym halo.meddra_seq_pref_term for halodb.vw_meddra_seq_pref_term;

