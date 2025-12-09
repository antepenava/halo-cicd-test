create or replace editionable trigger halodb.trg_gom_attachment_annotations_last_modified before
    insert or update on halodb.gom_attachment_annotations
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_attachment_annotations_last_modified enable;


-- sqlcl_snapshot {"hash":"a4909fcb12a9cabfb6bd24eb7d3c523a27331fdb","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_ANNOTATIONS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}