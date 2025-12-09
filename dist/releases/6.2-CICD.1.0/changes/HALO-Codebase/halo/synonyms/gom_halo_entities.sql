-- liquibase formatted sql
-- changeset HALO:1764328971062 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_halo_entities.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_halo_entities.sql:null:01977511c02534fff07bfb0d96204849cbbea9f0:create

create or replace editionable synonym halo.gom_halo_entities for halodb.vw_gom_halo_entities;

