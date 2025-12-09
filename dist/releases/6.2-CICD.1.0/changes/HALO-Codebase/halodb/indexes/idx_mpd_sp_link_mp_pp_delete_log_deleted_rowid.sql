-- liquibase formatted sql
-- changeset HALODB:1764329237605 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_delete_log_deleted_rowid.sql:null:8f46ddda69763be9d3d837dbe993cb9648806f3d:create

create index halodb.idx_mpd_sp_link_mp_pp_delete_log_deleted_rowid on
    halodb.mpd_sp_link_mp_pp_delete_log (
        deleted_rowid
    );

