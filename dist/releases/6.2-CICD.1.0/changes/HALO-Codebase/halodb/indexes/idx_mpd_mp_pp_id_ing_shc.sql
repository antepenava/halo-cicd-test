-- liquibase formatted sql
-- changeset HALODB:1764329226876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_id_ing_shc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_id_ing_shc.sql:null:3aa7ab9a4130dfff5757ad268602a91285483d5e:create

create index halodb.idx_mpd_mp_pp_id_ing_shc on
    halodb.mpd_mp_pp_ing (
        mpd_mp_pp_id,
        halo_code_substance
    );

