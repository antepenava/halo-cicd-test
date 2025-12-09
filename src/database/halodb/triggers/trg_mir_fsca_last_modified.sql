create or replace editionable trigger halodb.trg_mir_fsca_last_modified before
    insert or update on halodb.mir_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_fsca_last_modified enable;


-- sqlcl_snapshot {"hash":"e9aa8387e82d251e6e51ced9c71b896c80c346b4","type":"TRIGGER","name":"TRG_MIR_FSCA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}