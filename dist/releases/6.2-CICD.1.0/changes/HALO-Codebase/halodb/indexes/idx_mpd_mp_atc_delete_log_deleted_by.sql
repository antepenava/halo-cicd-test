-- liquibase formatted sql
-- changeset HALODB:1764329221706 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_atc_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_atc_delete_log_deleted_by.sql:null:b0ccf3b20f33dead47d0295ead5399d3704244e6:create

create index halodb.idx_mpd_mp_atc_delete_log_deleted_by on
    halodb.mpd_mp_atc_delete_log (
        deleted_by
    );

