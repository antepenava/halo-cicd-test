-- liquibase formatted sql
-- changeset HALO:1764328983298 stripComments:false  logicalFilePath:HALO-Codebase\halo\synonyms\map_reported_term.sql
-- sqlcl_snapshot src/database/halo/synonyms/map_reported_term.sql:null:e80d980ff1c164c68e22c7c20c7b227b67c706cb:create

create or replace editionable synonym halo.map_reported_term for halodb.vw_map_reported_term;

