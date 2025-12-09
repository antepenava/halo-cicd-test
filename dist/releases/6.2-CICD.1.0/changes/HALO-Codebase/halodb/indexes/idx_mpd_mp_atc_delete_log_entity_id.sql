-- liquibase formatted sql
-- changeset HALODB:1764329221918 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_delete_log_entity_id.sql:null:d6b813c164040292981605679f1da9fed306e045:create

create index halodb.idx_mpd_mp_atc_delete_log_entity_id on
    halodb.mpd_mp_atc_delete_log (
        entity_id
    );

