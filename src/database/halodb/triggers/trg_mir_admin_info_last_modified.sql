create or replace editionable trigger halodb.trg_mir_admin_info_last_modified before
    insert or update on halodb.mir_admin_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_admin_info_last_modified enable;


-- sqlcl_snapshot {"hash":"d70910b96649975f8a8afa3e74c1ce8a855ee0da","type":"TRIGGER","name":"TRG_MIR_ADMIN_INFO_LAST_MODIFIED","schemaName":"HALODB","sxml":""}