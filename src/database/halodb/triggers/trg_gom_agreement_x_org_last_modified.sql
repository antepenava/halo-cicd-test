create or replace editionable trigger halodb.trg_gom_agreement_x_org_last_modified before
    insert or update on halodb.gom_agreement_x_org
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_agreement_x_org_last_modified enable;


-- sqlcl_snapshot {"hash":"67aa735a214bb78edfb0ddb8778d5cef7ade9f5f","type":"TRIGGER","name":"TRG_GOM_AGREEMENT_X_ORG_LAST_MODIFIED","schemaName":"HALODB","sxml":""}