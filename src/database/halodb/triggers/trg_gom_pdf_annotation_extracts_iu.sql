create or replace editionable trigger halodb.trg_gom_pdf_annotation_extracts_iu before
    insert or update on halodb.gom_pdf_annotation_extracts
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_pdf_annotation_extracts_seq.nextval;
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

alter trigger halodb.trg_gom_pdf_annotation_extracts_iu enable;


-- sqlcl_snapshot {"hash":"1524bcce278cf006e095d1ac8e102accc25e83ec","type":"TRIGGER","name":"TRG_GOM_PDF_ANNOTATION_EXTRACTS_IU","schemaName":"HALODB","sxml":""}