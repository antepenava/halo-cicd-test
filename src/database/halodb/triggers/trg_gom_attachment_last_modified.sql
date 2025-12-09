create or replace editionable trigger halodb.trg_gom_attachment_last_modified before
    insert or update on halodb.gom_attachment
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_attachment_last_modified enable;


-- sqlcl_snapshot {"hash":"a6bde19fd3dec8ab2e89e5a6efcf8088293c9110","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}