-- liquibase formatted sql
-- changeset HALO:1764329084744 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_mpd_pi_picker.sql
-- sqlcl_snapshot src/database/halo/views/vw_mpd_pi_picker.sql:null:b5c50ade0bd8485eca3097774f661a42e7e0c294:create

create or replace force editionable view halo.vw_mpd_pi_picker (
    mpd_pi_id,
    product_type_id,
    product_type_desc,
    name_variation_type_id,
    name_variation_type_desc,
    halo_code,
    product_name_variation,
    created_date,
    nullified_date,
    owner_org_id,
    term_type_id,
    term_type_desc,
    created_by,
    hidden_flag,
    sender_local_code
) as
    select
        pi.mpd_pi_id,
        pi.product_type_id,
        decode(pi.product_type_id, 1, 'Medicinal', 3, 'Vaccine',
               2, 'Herbal', 20, 'Device', 21,
               'Medicinal/Device Comb', 'Other')                    product_type_desc,
        pi.name_variation_type_id,
        decode(pi.name_variation_type_id, 1, 'Scientific name', 3, 'Scientific + Str',
               5, 'Scientific + PhF', 7, 'Scientific + Str + PhF', 8,
               'Specific MP + MPIDs', 9, 'Specific PP + PHPIDs', 11, 'Brand name',
               13, 'Brand + Str', 15, 'Brand + PhF', 17,
               'Brand + Str + PhF', 20, 'Device name', 22, 'Device generic name',
               28, 'Specific Device + DEVIDs')                      name_variation_type_desc,
        pi.halo_code,
        pi.product_name_variation,
        pi.created_date,
        pi.nullified_date,
        pi.owner_org_id,
        pi.term_type_id,
        decode(pi.term_type_id, 1, 'Investigational', 'Authorised') term_type_desc,
        pi.created_by,
        pi.hidden_flag,
        pi.sender_local_code
    from
        halo.mpd_pi pi
    where
            nvl(pi.hidden_flag, 0) = 0
        and pi.nullified_date is null;

