-- liquibase formatted sql
-- changeset HALODB:1764329244137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_delete_log_deleted_timestamp.sql:null:08b03532ece441b30bf39fc08bc8a238e1861c69:create

create index halodb.idx_mpd_substance_delete_log_deleted_timestamp on
    halodb.mpd_substance_delete_log (
        deleted_timestamp
    );

