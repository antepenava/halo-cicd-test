create or replace editionable trigger halodb.trg_mir_mfr_ref_fsca_last_modified before
    insert or update on halodb.mir_mfr_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_mfr_ref_fsca_last_modified enable;


-- sqlcl_snapshot {"hash":"70b76bdb421b6138767f1509514298b5262d0b41","type":"TRIGGER","name":"TRG_MIR_MFR_REF_FSCA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}