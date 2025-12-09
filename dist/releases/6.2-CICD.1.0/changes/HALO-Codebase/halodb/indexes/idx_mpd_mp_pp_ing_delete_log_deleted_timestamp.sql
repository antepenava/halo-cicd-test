-- liquibase formatted sql
-- changeset HALODB:1764329227038 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_delete_log_deleted_timestamp.sql:null:c322147476a6096ca5fc02759e6d2f32b2dac6a3:create

create index halodb.idx_mpd_mp_pp_ing_delete_log_deleted_timestamp on
    halodb.mpd_mp_pp_ing_delete_log (
        deleted_timestamp
    );

