-- liquibase formatted sql
-- changeset HALO:1764328987524 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_synonym.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_synonym.sql:null:4fe0e15619311ae5e1e091ac8a4281fe39356442:create

create or replace editionable synonym halo.meddra_synonym for halodb.vw_meddra_synonym;

