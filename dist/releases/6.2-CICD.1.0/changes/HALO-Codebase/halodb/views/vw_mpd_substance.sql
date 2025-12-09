-- liquibase formatted sql
-- changeset HALODB:1764329937225 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance.sql:null:1ade09ac2dccbf8725e7f991ddb31a4a8b834a6b:create

create or replace force editionable view halodb.vw_mpd_substance (
    mpd_substance_id,
    product_type_id,
    term_type_id,
    name_variation_type_id,
    halo_code,
    substance_preferred_name,
    owner_org_id,
    mpd_st_source_id,
    cas_number,
    molecular_formula,
    comment_substance,
    classification,
    cbd,
    created_date,
    created_by,
    replaced_date,
    replaced_by,
    nullified_date,
    nullified_by,
    deprecated_flag,
    suppress_coding_flag,
    sender_local_code,
    mpd_pi_id,
    mpd_sp_id,
    last_modified_date,
    api_modified_date,
    api_last_modified_date
) as
    select
        mpd_substance_id,
        product_type_id,
        term_type_id,
        name_variation_type_id,
        halo_code,
        substance_preferred_name,
        owner_org_id,
        mpd_st_source_id,
        cas_number,
        molecular_formula,
        comment_substance,
        classification,
        cbd,
        created_date,
        created_by,
        replaced_date,
        replaced_by,
        nullified_date,
        nullified_by,
        deprecated_flag,
        suppress_coding_flag,
        sender_local_code,
        mpd_pi_id,
        mpd_sp_id,
        last_modified_date,
        api_modified_date,
        api_last_modified_date
    from
        halodb.mpd_substance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

