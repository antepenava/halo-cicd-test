-- liquibase formatted sql
-- changeset HALODB:1764329130464 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_lit_search_results_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_lit_search_results_entity_id.sql:null:fc9add71eb22985d7b8618c3901bd6ae7a213078:create

create index halodb.idx_gom_lit_search_results_entity_id on
    halodb.gom_lit_search_results (
        entity_id
    );

