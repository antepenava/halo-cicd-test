create or replace editionable trigger halodb.trg_gom_attachment_created before
    insert on halodb.gom_attachment /* https://insife.atlassian.net/browse/HLP-5497 */
    for each row
begin
    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;
exception
    when others then
        null;
end;
/

alter trigger halodb.trg_gom_attachment_created enable;


-- sqlcl_snapshot {"hash":"7ec54b67b998dab78fa4f41ad6eba5a7a282a054","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_CREATED","schemaName":"HALODB","sxml":""}