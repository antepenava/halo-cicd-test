-- liquibase formatted sql
-- changeset HALO:1764328999851 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\psr_batch.sql
-- sqlcl_snapshot src/database/halo/synonyms/psr_batch.sql:null:b60948580707d51513cb6d49cc9a36e0bedadcc2:create

create or replace editionable synonym halo.psr_batch for halodb.vw_psr_batch;

