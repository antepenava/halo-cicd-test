-- liquibase formatted sql
-- changeset HALO:1764329084100 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_mp_pp_sci_name.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_mp_pp_sci_name.sql:null:1ef67c94250afdd7d7aa1e2d2f46a90b77f641b4:create

create or replace force editionable view halo.vw_mpd_mp_pp_sci_name (
    mpd_mp_pp_id,
    halo_code_pp,
    scientific_name,
    halo_code_sp
) as
    select
        pp.mpd_mp_pp_id,
        pp.halo_code halo_code_pp,
        sp.scientific_name,
        sp.halo_code halo_code_sp
    from
             halo.mpd_mp_pp pp
        join halo.mpd_sp_link_mp_pp lnk on pp.mpd_mp_pp_id = lnk.mpd_mp_pp_id
        join halo.mpd_sp            sp on lnk.mpd_sp_id = sp.mpd_sp_id
    where
        sp.name_variation_type_id = 7;

