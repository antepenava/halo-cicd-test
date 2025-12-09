-- liquibase formatted sql
-- changeset HALODB:1764329237545 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_sp_link_mp_pp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_sp_link_mp_pp_delete_log_deleted_by.sql:null:e8e0fde747851ee9d90eac8403fc371928d96732:create

create index halodb.idx_mpd_sp_link_mp_pp_delete_log_deleted_by on
    halodb.mpd_sp_link_mp_pp_delete_log (
        deleted_by
    );

