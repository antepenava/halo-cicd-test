-- liquibase formatted sql
-- changeset HALODB:1764329238105 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_delete_log_deleted_by.sql:null:17f5805939f6c0c6ec33f7b771c1d568f9cc323e:create

create index halodb.idx_mpd_sp_link_pi_delete_log_deleted_by on
    halodb.mpd_sp_link_pi_delete_log (
        deleted_by
    );

