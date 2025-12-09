-- liquibase formatted sql
-- changeset HALO:1764328986331 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_seq_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_seq_soc_hlgt_comp.sql:null:41d0fda367d99bf23f0e8a9edb3d77b97d4c2ad7:create

create or replace editionable synonym halo.meddra_seq_soc_hlgt_comp for halodb.vw_meddra_seq_soc_hlgt_comp;

