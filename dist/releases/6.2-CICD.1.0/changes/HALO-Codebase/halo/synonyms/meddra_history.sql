-- liquibase formatted sql
-- changeset HALO:1764328984439 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\meddra_history.sql
-- sqlcl_snapshot src/database/halo/synonyms/meddra_history.sql:null:a1a6ae74ebcd8efad4f0bde023931652f5d5eaa3:create

create or replace editionable synonym halo.meddra_history for halodb.vw_meddra_history;

