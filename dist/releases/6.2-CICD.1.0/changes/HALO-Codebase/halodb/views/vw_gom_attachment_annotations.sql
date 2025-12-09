-- liquibase formatted sql
-- changeset HALODB:1764329887557 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_attachment_annotations.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_attachment_annotations.sql:null:3c92f502f17090e19c365371b16c0aef1ca08964:create

create or replace force editionable view halodb.vw_gom_attachment_annotations (
    gom_attachment_annotations_id,
    annotationid,
    documentid,
    user_id,
    annot_text,
    xfdfstring,
    create_time,
    last_modified_date,
    entity_id
) as
    select
        src.gom_attachment_annotations_id,
        src.annotationid,
        src.documentid,
        src.user_id,
        src.annot_text,
        src.xfdfstring,
        src.create_time,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_attachment_annotations src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

