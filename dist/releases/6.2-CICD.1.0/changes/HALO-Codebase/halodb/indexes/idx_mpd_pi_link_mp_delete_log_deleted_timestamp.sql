-- liquibase formatted sql
-- changeset HALODB:1764329232454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_delete_log_deleted_timestamp.sql:null:3f98ec95b3a941221d1bc350c04749a700e75e5a:create

create index halodb.idx_mpd_pi_link_mp_delete_log_deleted_timestamp on
    halodb.mpd_pi_link_mp_delete_log (
        deleted_timestamp
    );

