create or replace force editionable view interface_datamart.vw_mpd_sci_ing_grp_ing_delete_log (
    pk,
    mpd_sci_ing_grp_ing_id,
    session_id,
    deleted_by,
    deleted_rowid,
    deleted_timestamp
) as
    select
        src.pk,
        src.mpd_sci_ing_grp_ing_id,
        src.session_id,
        src.deleted_by,
        src.deleted_rowid,
        src.deleted_timestamp
    from
        halodb.vw_mpd_sci_ing_grp_ing_delete_log src;


-- sqlcl_snapshot {"hash":"9a29bc6cfc390f6c0f67c1524eb860e9f17b7510","type":"VIEW","name":"VW_MPD_SCI_ING_GRP_ING_DELETE_LOG","schemaName":"INTERFACE_DATAMART","sxml":""}