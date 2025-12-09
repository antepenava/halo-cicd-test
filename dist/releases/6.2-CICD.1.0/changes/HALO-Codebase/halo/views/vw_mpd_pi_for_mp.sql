-- liquibase formatted sql
-- changeset HALO:1764329084625 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_pi_for_mp.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_pi_for_mp.sql:null:561541db19b5c87a3261a07bc2fe65573f780686:create

create or replace force editionable view halo.vw_mpd_pi_for_mp (
    product_type_id,
    name_variation_type_id,
    halo_code,
    product_name_variation,
    created_date,
    nullified_date,
    owner_org_id,
    auth_type_id,
    created_by,
    hidden_flag,
    sender_local_code,
    mpd_pi_id,
    mpd_mp_id
) as
    select
        pi.product_type_id,
        pi.name_variation_type_id,
        pi.halo_code,
        pi.product_name_variation,
        pi.created_date,
        pi.nullified_date,
        pi.owner_org_id,
        pi.term_type_id,
        pi.created_by,
        pi.hidden_flag,
        pi.sender_local_code,
        pi.mpd_pi_id,
        l.mpd_mp_id
    from
             halo.mpd_pi pi
        join halo.mpd_pi_link_mp l on pi.mpd_pi_id = l.mpd_pi_id;

