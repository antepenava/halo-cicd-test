create or replace editionable trigger halodb.trg_gom_master_metadata_pdf_annotations after
    insert on halodb.gom_master_metadata
    for each row
begin
    if :new.score_type = 3 then
        halo.gom_pdf_annotations_insert(
            p_source            => 'Metadata',
            p_metadata_id       => :new.id,
            p_master_id         => :new.master_id,
            p_revision          => :new.master_revision,
            p_attachment_id     => null,
            p_dataelement_name  => :new.dataelement_name,
            p_dataelement_value => :new.dataelement_value
        );

    end if;
end;
/

alter trigger halodb.trg_gom_master_metadata_pdf_annotations enable;


-- sqlcl_snapshot {"hash":"e5459afb5acc9ebf7f81b6e13ab4eb7ce5f8a1d1","type":"TRIGGER","name":"TRG_GOM_MASTER_METADATA_PDF_ANNOTATIONS","schemaName":"HALODB","sxml":""}