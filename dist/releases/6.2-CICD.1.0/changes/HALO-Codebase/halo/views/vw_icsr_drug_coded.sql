-- liquibase formatted sql
-- changeset HALO:1764329078446 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_icsr_drug_coded.sql
-- sqlcl_snapshot src/database/halo/views/vw_icsr_drug_coded.sql:null:827a9e7ccbcbdd43c30a9e187d12607479c782f9:create

create or replace force editionable view halo.vw_icsr_drug_coded (
    id,
    g_k_2_2,
    mpd_pi_id,
    halo_code,
    product_type_id,
    name_variation_type_id,
    product_name_variation,
    owner_org_id,
    term_type_id
) as
    select
        d.id,
        d.g_k_2_2,
        pi.mpd_pi_id,
        pi.halo_code,
        pi.product_type_id,
        pi.name_variation_type_id,
        pi.product_name_variation,
        pi.owner_org_id,
        pi.term_type_id
    from
             halo.gom_e2br3_g_k d
        join halo.map_reported_term m on d.map_reported_term_id = m.map_reported_term_id
        join halo.mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id;

