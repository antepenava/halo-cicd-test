create or replace force editionable view interface_datamart.vw_mpd_sci_ing_grp_ing (
    mpd_sci_ing_grp_ing_id,
    mpd_substance_id,
    mpd_sci_ing_grp_id,
    master_id,
    revision,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_sci_ing_grp_ing_id,
        src.mpd_substance_id,
        src.mpd_sci_ing_grp_id,
        src.master_id,
        src.revision,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_sci_ing_grp_ing src;


-- sqlcl_snapshot {"hash":"a4fd59866aee765b6d60eac2bf2a442839ab8e14","type":"VIEW","name":"VW_MPD_SCI_ING_GRP_ING","schemaName":"INTERFACE_DATAMART","sxml":""}