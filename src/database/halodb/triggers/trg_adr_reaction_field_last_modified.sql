create or replace editionable trigger halodb.trg_adr_reaction_field_last_modified before
    insert or update on halodb.adr_reaction_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_reaction_field_last_modified enable;


-- sqlcl_snapshot {"hash":"bf8ec9eba2c353329310f703c464fd2e9a354033","type":"TRIGGER","name":"TRG_ADR_REACTION_FIELD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}