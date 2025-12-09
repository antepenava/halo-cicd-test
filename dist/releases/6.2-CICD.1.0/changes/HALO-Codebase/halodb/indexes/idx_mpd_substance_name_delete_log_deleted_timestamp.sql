-- liquibase formatted sql
-- changeset HALODB:1764329245525 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_substance_name_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_substance_name_delete_log_deleted_timestamp.sql:null:bd999d4614d8002ec647a259ecc84da671994826:create

create index halodb.idx_mpd_substance_name_delete_log_deleted_timestamp on
    halodb.mpd_substance_name_delete_log (
        deleted_timestamp
    );

