-- liquibase formatted sql
-- changeset HALODB:1764329222480 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_delete_log_entity_id.sql:null:f1bb9d212d64400f0e4b2f23b3e3a147dc6cf3fe:create

create index halodb.idx_mpd_mp_delete_log_entity_id on
    halodb.mpd_mp_delete_log (
        entity_id
    );

