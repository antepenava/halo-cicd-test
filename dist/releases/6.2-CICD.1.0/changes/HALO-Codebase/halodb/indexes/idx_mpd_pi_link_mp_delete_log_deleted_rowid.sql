-- liquibase formatted sql
-- changeset HALODB:1764329232391 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_delete_log_deleted_rowid.sql:null:230d2f327244c51a71b715299635755cd72dec63:create

create index halodb.idx_mpd_pi_link_mp_delete_log_deleted_rowid on
    halodb.mpd_pi_link_mp_delete_log (
        deleted_rowid
    );

