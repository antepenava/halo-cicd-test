-- liquibase formatted sql
-- changeset HALO:1764329084443 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_pi_for_device.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_pi_for_device.sql:null:5d12ad7c0ed4f9450840d9ff13127ea35a2bb9a4:create

create or replace force editionable view halo.vw_mpd_pi_for_device (
    mpd_pi_id,
    product_type_id,
    name_variation_type_id,
    halo_code,
    product_name_variation,
    created_date,
    nullified_date,
    owner_org_id,
    term_type_id,
    created_by,
    hidden_flag,
    sender_local_code
) as
    select
        pi.mpd_pi_id,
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
        pi.sender_local_code
    from
        halo.mpd_pi pi
    where
            nvl(hidden_flag, 0) = 0
        and nullified_date is null
        and product_type_id in ( 20, 21 )
        and term_type_id = 3;

