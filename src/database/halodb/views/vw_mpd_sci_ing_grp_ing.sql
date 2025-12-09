create or replace force editionable view halodb.vw_mpd_sci_ing_grp_ing (
    mpd_sci_ing_grp_ing_id,
    mpd_substance_id,
    master_id,
    revision,
    mpd_sci_ing_grp_id,
    last_modified_date
) as
    select
        mpd_sci_ing_grp_ing_id,
        mpd_substance_id,
        master_id,
        revision,
        mpd_sci_ing_grp_id,
        last_modified_date
    from
        halodb.mpd_sci_ing_grp_ing
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"bb83c04e8a19c694f7baebafe2c1b4dd916140f2","type":"VIEW","name":"VW_MPD_SCI_ING_GRP_ING","schemaName":"HALODB","sxml":""}