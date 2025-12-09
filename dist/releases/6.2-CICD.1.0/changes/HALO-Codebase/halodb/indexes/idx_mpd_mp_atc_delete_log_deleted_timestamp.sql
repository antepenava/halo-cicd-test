-- liquibase formatted sql
-- changeset HALODB:1764329221853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_delete_log_deleted_timestamp.sql:null:c3bc80be2a5606635fa00fee29ee20c21e555ccd:create

create index halodb.idx_mpd_mp_atc_delete_log_deleted_timestamp on
    halodb.mpd_mp_atc_delete_log (
        deleted_timestamp
    );

