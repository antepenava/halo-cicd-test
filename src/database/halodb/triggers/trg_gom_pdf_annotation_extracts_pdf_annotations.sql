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


-- sqlcl_snapshot {"hash":"f138a4b346cbc097320ec8ff11276b4b18bf9d50","type":"TRIGGER","name":"TRG_GOM_PDF_ANNOTATION_EXTRACTS_PDF_ANNOTATIONS","schemaName":"HALODB","sxml":""}