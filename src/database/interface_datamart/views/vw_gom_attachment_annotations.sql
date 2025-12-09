create or replace force editionable view interface_datamart.vw_gom_attachment_annotations (
    annotationid,
    user_id,
    annot_text,
    create_time,
    documentid,
    xfdfstring,
    last_modified_date,
    source_rowid
) as
    select
        src.annotationid,
        src.user_id,
        src.annot_text,
        src.create_time,
        src.documentid,
        src.xfdfstring,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_gom_attachment_annotations src;


-- sqlcl_snapshot {"hash":"b308e76ed998b180e21f3e0efb9bf852b2b88d55","type":"VIEW","name":"VW_GOM_ATTACHMENT_ANNOTATIONS","schemaName":"INTERFACE_DATAMART","sxml":""}