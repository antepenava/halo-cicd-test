-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329957036 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_gom_attachment_annotations.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_gom_attachment_annotations.sql:null:b308e76ed998b180e21f3e0efb9bf852b2b88d55:create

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

