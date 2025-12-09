-- liquibase formatted sql
-- changeset HALODB:1764329227223 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_last_modified_date.sql:null:f6eb8af97f9d745584233afa74ee46589d308b41:create

create index halodb.idx_mpd_mp_pp_ing_last_modified_date on
    halodb.mpd_mp_pp_ing (
        last_modified_date
    );

