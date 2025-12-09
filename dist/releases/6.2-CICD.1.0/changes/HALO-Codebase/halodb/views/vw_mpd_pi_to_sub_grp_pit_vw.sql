-- liquibase formatted sql
-- changeset HALODB:1764329935491 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_pi_to_sub_grp_pit_vw.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_pi_to_sub_grp_pit_vw.sql:null:4c7967272186429e34fde02128760b2f72e6a6a7:create

create or replace force editionable view halodb.vw_mpd_pi_to_sub_grp_pit_vw (
    mpd_pi_id,
    halo_code_pi,
    product_type_id,
    name_variation_type_id,
    product_name_variation_display,
    substance_preferred_name,
    halo_code_sub_grp,
    substance_group_name,
    count_pi,
    count_sp_pi_links,
    count_sp,
    count_ings,
    count_substances,
    count_substance_grps,
    count_all
) as
    select
        mpd_pi_id,
        halo_code_pi,
        product_type_id,
        name_variation_type_id,
        product_name_variation_display,
        substance_preferred_name,
        halo_code_sub_grp,
        substance_group_name,
        count_pi,
        count_sp_pi_links,
        count_sp,
        count_ings,
        count_substances,
        count_substance_grps,
        count_all
    from
        halodb.mpd_pi_to_sub_grp_pit_vw;

