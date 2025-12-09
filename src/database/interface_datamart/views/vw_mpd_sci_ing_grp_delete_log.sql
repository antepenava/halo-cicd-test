create or replace force editionable view interface_datamart.vw_mpd_sci_ing_grp_delete_log (
    pk,
    mpd_sci_ing_grp_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sci_ing_grp_delete_log src;


-- sqlcl_snapshot {"hash":"397343e5d8c67a94110af9860e2b8b744c19bef0","type":"VIEW","name":"VW_MPD_SCI_ING_GRP_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}