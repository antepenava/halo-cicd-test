-- liquibase formatted sql
-- changeset HALODB:1764329238170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_pi_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_pi_delete_log_deleted_rowid.sql:null:b50def3f320ab87c7a8a11b7abd564931023f14d:create

create index halodb.idx_mpd_sp_link_pi_delete_log_deleted_rowid on
    halodb.mpd_sp_link_pi_delete_log (
        deleted_rowid
    );

