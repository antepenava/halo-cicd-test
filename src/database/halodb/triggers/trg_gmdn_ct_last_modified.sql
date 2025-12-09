create or replace editionable trigger halodb.trg_gmdn_ct_last_modified before
    insert or update on halodb.gmdn_ct
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_last_modified enable;


-- sqlcl_snapshot {"hash":"cd18bc8b6645db23adbdc7342d44119d7ac59b00","type":"TRIGGER","name":"TRG_GMDN_CT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}