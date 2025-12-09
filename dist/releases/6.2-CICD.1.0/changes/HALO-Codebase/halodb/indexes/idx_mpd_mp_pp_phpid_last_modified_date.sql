-- liquibase formatted sql
-- changeset HALODB:1764329227982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_phpid_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_phpid_last_modified_date.sql:null:456b1780b028fccd9ee6b11deef9c91cadd77fcd:create

create index halodb.idx_mpd_mp_pp_phpid_last_modified_date on
    halodb.mpd_mp_pp_phpid (
        last_modified_date
    );

