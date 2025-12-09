-- liquibase formatted sql
-- changeset HALODB:1764329227407 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_mpd_mp_pp_ing_shc.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_mpd_mp_pp_ing_shc.sql:null:a12b62a2075f00c53de266c8f4ab166977992e5c:create

create index halodb.idx_mpd_mp_pp_ing_shc on
    halodb.mpd_mp_pp_ing (
        halo_code_substance
    );

