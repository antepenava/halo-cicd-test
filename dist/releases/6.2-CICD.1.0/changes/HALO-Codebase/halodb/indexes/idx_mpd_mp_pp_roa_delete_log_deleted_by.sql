-- liquibase formatted sql
-- changeset HALODB:1764329228025 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_roa_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_roa_delete_log_deleted_by.sql:null:3aafd03e260e6c53b8619ef6afc26f33185f1dac:create

create index halodb.idx_mpd_mp_pp_roa_delete_log_deleted_by on
    halodb.mpd_mp_pp_roa_delete_log (
        deleted_by
    );

