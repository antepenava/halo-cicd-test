-- liquibase formatted sql
-- changeset HALO:1764328985862 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_hlgt_hlt_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_hlgt_hlt_comp.sql:null:56afe1d7c5d6947f46a4ee4ef1aee152d41d0196:create

create or replace editionable synonym halo.meddra_seq_hlgt_hlt_comp for halodb.vw_meddra_seq_hlgt_hlt_comp;

