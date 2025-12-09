-- liquibase formatted sql
-- changeset HALODB:1764329225634 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_name_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_name_delete_log_entity_id.sql:null:a0a135ed28a8a2fa7081fb7a0219c9137074ec40:create

create index halodb.idx_mpd_mp_name_delete_log_entity_id on
    halodb.mpd_mp_name_delete_log (
        entity_id
    );

