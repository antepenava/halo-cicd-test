-- liquibase formatted sql
-- changeset HALODB:1764329807500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_pdf_annotation_extracts_pdf_annotations.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_pdf_annotation_extracts_pdf_annotations.sql:null:25c677146e24dde390f1600fd77c935fb604e2d5:create

create or replace editionable trigger halodb.trg_gom_pdf_annotation_extracts_pdf_annotations after
    insert on halodb.gom_pdf_annotation_extracts
    for each row
begin
    halo.gom_pdf_annotations_insert(
        p_source            => 'Lambda',
        p_metadata_id       => null,
        p_master_id         => null,
        p_revision          => null,
        p_attachment_id     => :new.attachment_id,
        p_dataelement_name  => null,
        p_dataelement_value => null,
        p_lambda_json       => :new.json_response
    );
end;
/

alter trigger halodb.trg_gom_pdf_annotation_extracts_pdf_annotations enable;

