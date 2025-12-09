-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329989244 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_pp_ing.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_pp_ing.sql:null:c96415fcf561d2e88989397325159c2d05aa23f8:create

create or replace force editionable view interface_datamart.vw_mpd_mp_pp_ing (
    mpd_mp_pp_ing_id,
    mpd_mp_pp_id,
    mpd_substance_id,
    ingredient_role_id,
    low_amount_numer_prefix_id,
    low_amount_numer_unit_id,
    low_amount_denom_prefix_id,
    low_amount_denom_unit_id,
    high_amount_numer_prefix_id,
    high_amount_numer_unit_id,
    high_amount_denom_prefix_id,
    high_amount_denom_unit_id,
    concentration_type_id,
    halo_code_substance,
    low_amount_numer_value,
    low_amount_denom_value,
    high_amount_numer_value,
    high_amount_denom_value,
    sender_local_code,
    low_amount_numer_unit,
    low_amount_denom_unit,
    high_amount_numer_unit,
    high_amount_denom_unit,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_pp_ing_id,
        src.mpd_mp_pp_id,
        src.mpd_substance_id,
        src.ingredient_role_id,
        src.low_amount_numer_prefix_id,
        src.low_amount_numer_unit_id,
        src.low_amount_denom_prefix_id,
        src.low_amount_denom_unit_id,
        src.high_amount_numer_prefix_id,
        src.high_amount_numer_unit_id,
        src.high_amount_denom_prefix_id,
        src.high_amount_denom_unit_id,
        src.concentration_type_id,
        src.halo_code_substance,
        src.low_amount_numer_value,
        src.low_amount_denom_value,
        src.high_amount_numer_value,
        src.high_amount_denom_value,
        src.sender_local_code,
        src.low_amount_numer_unit,
        src.low_amount_denom_unit,
        src.high_amount_numer_unit,
        src.high_amount_denom_unit,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_mp_pp_ing src;

