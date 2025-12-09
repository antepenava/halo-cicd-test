create or replace force editionable view halo.vw_mpd_mp_group (
    master_id,
    revision,
    mpd_st_source_id,
    name_variation_type_id,
    sender_local_code,
    product_type_id,
    comment_mp_group,
    mpd_pi_id,
    mpd_mp_group_id,
    halo_code,
    master_title,
    master_description,
    master_approved_revision,
    master_deactivated
) as
    select
        g.master_id,
        g.revision,
        g.mpd_st_source_id,
        g.name_variation_type_id,
        g.sender_local_code,
        g.product_type_id,
        g.comment_mp_group,
        g.mpd_pi_id,
        g.mpd_mp_group_id,
        g.halo_code,
        gpm.master_title,
        gpm.master_description,
        gpm.master_approved_revision,
        gpm.master_deactivated
    from
             mpd_mp_group g
        join gom_process_master gpm on g.master_id = gpm.master_id
                                       and g.revision = gpm.revision;


-- sqlcl_snapshot {"hash":"edd56af5f002a9917ba38cdd2096ad6cdc81ce9b","type":"VIEW","name":"VW_MPD_MP_GROUP","schemaName":"HALO","sxml":""}