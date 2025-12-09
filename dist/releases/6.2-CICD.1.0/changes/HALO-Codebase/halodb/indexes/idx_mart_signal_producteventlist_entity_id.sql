-- liquibase formatted sql
-- changeset HALODB:1764329174922 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mart_signal_producteventlist_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mart_signal_producteventlist_entity_id.sql:null:a8d691578051cbe8e29976ee5628615736c90448:create

create index halodb.idx_mart_signal_producteventlist_entity_id on
    halodb.mart_signal_producteventlist (
        entity_id
    );

