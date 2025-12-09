-- liquibase formatted sql
-- changeset HALODB:1764329094262 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\cidx_mpd_mp_pnv.sql
-- sqlcl_snapshot src/database/halodb/indexes/cidx_mpd_mp_pnv.sql:null:97f1598eb9debd73471d0c1dab7974a36971d5a0:create

create index halodb.cidx_mpd_mp_pnv on
    halodb.mpd_pi (
        product_name_variation
    )
        indextype is ctxsys.context;

