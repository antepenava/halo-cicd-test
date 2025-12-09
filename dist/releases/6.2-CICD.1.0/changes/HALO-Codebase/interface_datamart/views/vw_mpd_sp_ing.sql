-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329991111 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sp_ing.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sp_ing.sql:null:3e6ae6000f5bd8c2a7730ed5e93f0839009fc206:create

create or replace force editionable view interface_datamart.vw_mpd_sp_ing (
    mpd_sp_ing_id,
    mpd_sp_id,
    mpd_substance_id,
    ingredient_role_id,
    concentration_type_id,
    low_amount_numer_prefix_id,
    low_amount_numer_unit_id,
    low_amount_denom_prefix_id,
    low_amount_denom_unit_id,
    high_amount_numer_prefix_id,
    high_amount_numer_unit_id,
    high_amount_denom_prefix_id,
    high_amount_denom_unit_id,
    halo_code_sp,
    halo_code_substance,
    low_amount_numer_value,
    low_amount_denom_value,
    high_amount_numer_value,
    high_amount_denom_value,
    sender_local_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_sp_ing_id,
        src.mpd_sp_id,
        src.mpd_substance_id,
        src.ingredient_role_id,
        src.concentration_type_id,
        src.low_amount_numer_prefix_id,
        src.low_amount_numer_unit_id,
        src.low_amount_denom_prefix_id,
        src.low_amount_denom_unit_id,
        src.high_amount_numer_prefix_id,
        src.high_amount_numer_unit_id,
        src.high_amount_denom_prefix_id,
        src.high_amount_denom_unit_id,
        src.halo_code_sp,
        src.halo_code_substance,
        src.low_amount_numer_value,
        src.low_amount_denom_value,
        src.high_amount_numer_value,
        src.high_amount_denom_value,
        src.sender_local_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_sp_ing src;

