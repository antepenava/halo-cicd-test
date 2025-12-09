-- liquibase formatted sql
-- changeset HALODB:1764329222772 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_group_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_group_delete_log_entity_id.sql:null:e9fb40889fcf1931d82dee2ce7a4dc13a06a4418:create

create index halodb.idx_mpd_mp_group_delete_log_entity_id on
    halodb.mpd_mp_group_delete_log (
        entity_id
    );

