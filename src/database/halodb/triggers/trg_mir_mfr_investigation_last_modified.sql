create or replace editionable trigger halodb.trg_mir_mfr_investigation_last_modified before
    insert or update on halodb.mir_mfr_investigation
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_investigation_last_modified enable;


-- sqlcl_snapshot {"hash":"51fcb22473f91f7a6091942327b7e5811a1cde8f","type":"TRIGGER","name":"TRG_MIR_MFR_INVESTIGATION_LAST_MODIFIED","schemaName":"HALODB","sxml":""}