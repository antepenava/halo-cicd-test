-- liquibase formatted sql
-- changeset HALODB:1764329232327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_pi_link_mp_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_pi_link_mp_delete_log_deleted_by.sql:null:2be209dbeb4d01a2c99fb5a81dd4ea935cd1398d:create

create index halodb.idx_mpd_pi_link_mp_delete_log_deleted_by on
    halodb.mpd_pi_link_mp_delete_log (
        deleted_by
    );

