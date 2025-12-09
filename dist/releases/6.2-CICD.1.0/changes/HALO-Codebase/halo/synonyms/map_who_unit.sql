-- liquibase formatted sql
-- changeset HALO:1764328983360 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\map_who_unit.sql
-- sqlcl_snapshot src/database/halo/synonyms/map_who_unit.sql:null:345357649c8f3d91adc5ad8c7ff9545ec3ec38c9:create

create or replace editionable synonym halo.map_who_unit for halodb.vw_map_who_unit;

