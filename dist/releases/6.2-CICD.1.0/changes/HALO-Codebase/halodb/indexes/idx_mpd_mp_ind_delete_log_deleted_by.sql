-- liquibase formatted sql
-- changeset HALODB:1764329223345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_ind_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_ind_delete_log_deleted_by.sql:null:eddccdf6649fcb3000461e64902d0753005a5496:create

create index halodb.idx_mpd_mp_ind_delete_log_deleted_by on
    halodb.mpd_mp_ind_delete_log (
        deleted_by
    );

