-- liquibase formatted sql
-- changeset HALO:1764328987244 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_soc_hlgt_comp.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_soc_hlgt_comp.sql:null:c0b24e25fe5cc92fe5ba2220bbeac1558324d7e8:create

create or replace editionable synonym halo.meddra_soc_hlgt_comp for halodb.vw_meddra_soc_hlgt_comp;

