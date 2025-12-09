-- liquibase formatted sql
-- changeset HALO:1764328986464 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_serious_terms.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_serious_terms.sql:null:6977041c47d0e86bb973d974f72ce7dfae0f89b4:create

create or replace editionable synonym halo.meddra_serious_terms for halodb.vw_meddra_serious_terms;

