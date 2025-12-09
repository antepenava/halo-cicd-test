-- liquibase formatted sql
-- changeset HALO:1764328983174 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\map_icsr_substance_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/map_icsr_substance_term.sql:null:b871c81df029dbbcfa45c246f9ab2d95f7b6a396:create

create or replace editionable synonym halo.map_icsr_substance_term for halodb.vw_map_icsr_substance_term;

