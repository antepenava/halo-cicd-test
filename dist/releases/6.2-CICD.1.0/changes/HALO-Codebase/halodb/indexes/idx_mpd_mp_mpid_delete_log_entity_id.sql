-- liquibase formatted sql
-- changeset HALODB:1764329224808 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_mpid_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_mpid_delete_log_entity_id.sql:null:a325e847d95b1fd964869ff2f29ffa383834d8c4:create

create index halodb.idx_mpd_mp_mpid_delete_log_entity_id on
    halodb.mpd_mp_mpid_delete_log (
        entity_id
    );

