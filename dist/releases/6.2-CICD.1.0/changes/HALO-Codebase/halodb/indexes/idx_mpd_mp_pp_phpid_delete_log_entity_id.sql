-- liquibase formatted sql
-- changeset HALODB:1764329227839 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_delete_log_entity_id.sql:null:183be2db6bd7e225b1653460c2294834bedc17d2:create

create index halodb.idx_mpd_mp_pp_phpid_delete_log_entity_id on
    halodb.mpd_mp_pp_phpid_delete_log (
        entity_id
    );

