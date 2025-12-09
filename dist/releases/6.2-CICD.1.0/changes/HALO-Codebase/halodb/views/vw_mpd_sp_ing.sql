-- liquibase formatted sql
-- changeset HALODB:1764329936003 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_sp_ing.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_sp_ing.sql:null:6acfaf39aee6147d8310716ebd7c4f746413e2e3:create

create or replace force editionable view halodb.vw_mpd_sp_ing (
    mpd_sp_id,
    halo_code_sp,
    mpd_substance_id,
    halo_code_substance,
    ingredient_role_id,
    low_amount_numer_value,
    low_amount_denom_value,
    high_amount_numer_value,
    high_amount_denom_value,
    concentration_type_id,
    low_amount_numer_prefix_id,
    low_amount_numer_unit_id,
    low_amount_denom_prefix_id,
    low_amount_denom_unit_id,
    high_amount_numer_prefix_id,
    high_amount_numer_unit_id,
    high_amount_denom_prefix_id,
    high_amount_denom_unit_id,
    sender_local_code,
    mpd_sp_ing_id,
    last_modified_date,
    entity_id
) as
    select
        mpd_sp_id,
        halo_code_sp,
        mpd_substance_id,
        halo_code_substance,
        ingredient_role_id,
        low_amount_numer_value,
        low_amount_denom_value,
        high_amount_numer_value,
        high_amount_denom_value,
        concentration_type_id,
        low_amount_numer_prefix_id,
        low_amount_numer_unit_id,
        low_amount_denom_prefix_id,
        low_amount_denom_unit_id,
        high_amount_numer_prefix_id,
        high_amount_numer_unit_id,
        high_amount_denom_prefix_id,
        high_amount_denom_unit_id,
        sender_local_code,
        mpd_sp_ing_id,
        last_modified_date,
        entity_id
    from
        halodb.mpd_sp_ing
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

