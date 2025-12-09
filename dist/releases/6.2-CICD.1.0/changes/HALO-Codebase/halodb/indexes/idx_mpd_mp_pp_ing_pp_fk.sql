-- liquibase formatted sql
-- changeset HALODB:1764329227345 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_pp_fk.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_pp_fk.sql:null:c4ce53b999f3af571ccc532eb0b261ee02f81f99:create

create index halodb.idx_mpd_mp_pp_ing_pp_fk on
    halodb.mpd_mp_pp_ing (
        mpd_mp_pp_id
    );

