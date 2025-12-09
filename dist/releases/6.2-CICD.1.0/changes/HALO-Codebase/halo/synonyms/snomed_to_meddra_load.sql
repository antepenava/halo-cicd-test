-- liquibase formatted sql
-- changeset HALO:1764329000779 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\snomed_to_meddra_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/snomed_to_meddra_load.sql:null:b54049a02df7ae2c6d2035eae1c349c98bcb0fb3:create

create or replace editionable synonym halo.snomed_to_meddra_load for halodb.vw_snomed_to_meddra_load;

