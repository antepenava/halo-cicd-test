-- liquibase formatted sql
-- changeset HALO:1764329000723 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\snomed_to_meddra.sql
-- sqlcl_snapshot src/database/halo/synonyms/snomed_to_meddra.sql:null:d9996b81486c0e23a6810cb059960c813bfa6c4c:create

create or replace editionable synonym halo.snomed_to_meddra for halodb.vw_snomed_to_meddra;

