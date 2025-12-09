create or replace editionable trigger halodb.trg_gom_pdf_annotations_iu before
    insert or update on halodb.gom_pdf_annotations
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_pdf_annotations_seq.nextval;
        end if;

        :new.created_date := current_timestamp;
        :new.last_modified_date := current_timestamp;
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    else
        :new.last_modified_date := current_timestamp;
    end if;
end;
/

alter trigger halodb.trg_gom_pdf_annotations_iu enable;


-- sqlcl_snapshot {"hash":"9edbb55cdc8c0c8f7a232240def4395f0bbeb399","type":"TRIGGER","name":"TRG_GOM_PDF_ANNOTATIONS_IU","schemaName":"HALODB","sxml":""}