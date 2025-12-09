-- liquibase formatted sql
-- changeset HALO:1764328987378 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_soc_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_soc_term.sql:null:ef69fef2574e00f66e2b61c66f9b7ca21093ec68:create

create or replace editionable synonym halo.meddra_soc_term for halodb.vw_meddra_soc_term;

