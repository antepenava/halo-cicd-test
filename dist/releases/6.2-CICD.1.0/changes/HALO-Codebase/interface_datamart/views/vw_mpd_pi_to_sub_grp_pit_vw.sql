-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990581 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_pi_to_sub_grp_pit_vw.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_pi_to_sub_grp_pit_vw.sql:null:02b637e2ba1152d613ca1235fe106107f9aefe6c:create

create or replace force editionable view interface_datamart.vw_mpd_pi_to_sub_grp_pit_vw (
    mpd_pi_id,
    name_variation_type_id,
    product_type_id,
    count_all,
    count_ings,
    count_pi,
    count_sp,
    count_sp_pi_links,
    count_substances,
    count_substance_grps,
    halo_code_pi,
    halo_code_sub_grp,
    product_name_variation_display,
    substance_group_name,
    substance_preferred_name,
    source_rowid
) as
    select
        src.mpd_pi_id,
        src.name_variation_type_id,
        src.product_type_id,
        src.count_all,
        src.count_ings,
        src.count_pi,
        src.count_sp,
        src.count_sp_pi_links,
        src.count_substances,
        src.count_substance_grps,
        src.halo_code_pi,
        src.halo_code_sub_grp,
        src.product_name_variation_display,
        src.substance_group_name,
        src.substance_preferred_name,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_pi_to_sub_grp_pit_vw src;

