create or replace editionable trigger halodb.trg_gom_activity_reg_last_modified before
    insert or update on halodb.gom_activity_reg
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_activity_reg_last_modified enable;


-- sqlcl_snapshot {"hash":"61d3b7c66ed3635c6e3e4dbd9adf2c5948a78ebc","type":"TRIGGER","name":"TRG_GOM_ACTIVITY_REG_LAST_MODIFIED","schemaName":"HALODB","sxml":""}