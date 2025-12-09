create or replace force editionable view halodb.vw_mpd_st_pharm_form (
    mpd_st_pharm_form_id,
    term_type_id,
    halo_code,
    pharm_form_name,
    version_date,
    owner_org_id,
    mpd_st_source_id,
    comment_pharmform,
    created_date,
    created_by,
    replaced_by,
    replaced_date,
    nullified_date,
    nullified_by,
    deprecated_flag,
    sender_local_code,
    parent_st_pharm_form_id,
    last_modified_date,
    api_modified_date,
    api_last_modified_date
) as
    select
        mpd_st_pharm_form_id,
        term_type_id,
        halo_code,
        pharm_form_name,
        version_date,
        owner_org_id,
        mpd_st_source_id,
        comment_pharmform,
        created_date,
        created_by,
        replaced_by,
        replaced_date,
        nullified_date,
        nullified_by,
        deprecated_flag,
        sender_local_code,
        parent_st_pharm_form_id,
        last_modified_date,
        api_modified_date,
        api_last_modified_date
    from
        halodb.mpd_st_pharm_form
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"e3103559dd2906acb6bed50f2a111adc4afe9964","type":"VIEW","name":"VW_MPD_ST_PHARM_FORM","schemaName":"HALODB","sxml":""}