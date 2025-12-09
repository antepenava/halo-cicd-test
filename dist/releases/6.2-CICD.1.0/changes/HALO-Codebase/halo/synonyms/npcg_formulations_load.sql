-- liquibase formatted sql
-- changeset HALO:1764328999499 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\npcg_formulations_load.sql
-- sqlcl_snapshot src/database/halo/synonyms/npcg_formulations_load.sql:null:c7dd14cafc106900b634ec93ec3844a1ede59eef:create

create or replace editionable synonym halo.npcg_formulations_load for halodb.vw_npcg_formulations_load;

