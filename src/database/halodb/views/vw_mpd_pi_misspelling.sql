create or replace force editionable view halodb.vw_mpd_pi_misspelling (
    misspelling_name,
    owner_org_id,
    created_date,
    created_by,
    nullified_date,
    nullified_by,
    sender_local_code,
    mpd_pi_misspelling_id,
    mpd_st_source_id,
    standard_name,
    last_modified_date,
    updated_date,
    updated_by,
    entity_id
) as
    select
        misspelling_name,
        owner_org_id,
        created_date,
        created_by,
        nullified_date,
        nullified_by,
        sender_local_code,
        mpd_pi_misspelling_id,
        mpd_st_source_id,
        standard_name,
        last_modified_date,
        updated_date,
        updated_by,
        entity_id
    from
        halodb.mpd_pi_misspelling
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"5052c1d7b79e3febcea003870aad354346d45921","type":"VIEW","name":"VW_MPD_PI_MISSPELLING","schemaName":"HALODB","sxml":""}