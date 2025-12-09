-- liquibase formatted sql
-- changeset HALO:1764328987731 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_to_snomed.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_to_snomed.sql:null:75a2464fe5f137d9dbcc9ec89e0945b39822d010:create

create or replace editionable synonym halo.meddra_to_snomed for halodb.vw_meddra_to_snomed;

