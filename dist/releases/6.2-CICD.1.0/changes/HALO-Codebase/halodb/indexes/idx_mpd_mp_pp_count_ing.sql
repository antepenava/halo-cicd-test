-- liquibase formatted sql
-- changeset HALODB:1764329226470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_count_ing.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_count_ing.sql:null:15e43dd212d79ca1b7e0b23f010fee94051dd23e:create

create index halodb.idx_mpd_mp_pp_count_ing on
    halodb.mpd_mp_pp (
        count_ing
    );

