-- liquibase formatted sql
-- changeset HALODB:1764329934144 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_mp_pp_ing.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_mp_pp_ing.sql:null:bb18d9b79030582954494cc927cec6921c5e48d5:create

create or replace force editionable view halodb.vw_mpd_mp_pp_ing (
    mpd_mp_pp_id,
    mpd_substance_id,
    halo_code_substance,
    ingredient_role_id,
    low_amount_numer_value,
    low_amount_numer_prefix_id,
    low_amount_numer_unit_id,
    low_amount_denom_value,
    low_amount_denom_prefix_id,
    low_amount_denom_unit_id,
    high_amount_numer_value,
    high_amount_numer_prefix_id,
    high_amount_numer_unit_id,
    high_amount_denom_value,
    high_amount_denom_prefix_id,
    high_amount_denom_unit_id,
    concentration_type_id,
    sender_local_code,
    mpd_mp_pp_ing_id,
    low_amount_numer_unit,
    low_amount_denom_unit,
    high_amount_numer_unit,
    high_amount_denom_unit,
    last_modified_date
) as
    select
        mpd_mp_pp_id,
        mpd_substance_id,
        halo_code_substance,
        ingredient_role_id,
        low_amount_numer_value,
        low_amount_numer_prefix_id,
        low_amount_numer_unit_id,
        low_amount_denom_value,
        low_amount_denom_prefix_id,
        low_amount_denom_unit_id,
        high_amount_numer_value,
        high_amount_numer_prefix_id,
        high_amount_numer_unit_id,
        high_amount_denom_value,
        high_amount_denom_prefix_id,
        high_amount_denom_unit_id,
        concentration_type_id,
        sender_local_code,
        mpd_mp_pp_ing_id,
        low_amount_numer_unit,
        low_amount_denom_unit,
        high_amount_numer_unit,
        high_amount_denom_unit,
        last_modified_date
    from
        halodb.mpd_mp_pp_ing
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

