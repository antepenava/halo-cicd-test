-- liquibase formatted sql
-- changeset HALO:1764328977361 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\gom_system_baseline.sql
-- sqlcl_snapshot src/database/halo/synonyms/gom_system_baseline.sql:null:cb33be18d5efe425893e51ff3f4267336c2549cd:create

create or replace editionable synonym halo.gom_system_baseline for halodb.vw_gom_system_baseline;

