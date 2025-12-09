-- liquibase formatted sql
-- changeset HALODB:1764329226925 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_delete_log_deleted_by.sql:null:675e3594dac8c1e08ca6344619ac2a13ba2e03fd:create

create index halodb.idx_mpd_mp_pp_ing_delete_log_deleted_by on
    halodb.mpd_mp_pp_ing_delete_log (
        deleted_by
    );

