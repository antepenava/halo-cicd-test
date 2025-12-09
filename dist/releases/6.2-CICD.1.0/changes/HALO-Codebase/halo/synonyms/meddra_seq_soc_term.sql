-- liquibase formatted sql
-- changeset HALO:1764328986404 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_soc_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_soc_term.sql:null:21c9a4c1082ec6a9f7ead149ec311de7bd021612:create

create or replace editionable synonym halo.meddra_seq_soc_term for halodb.vw_meddra_seq_soc_term;

