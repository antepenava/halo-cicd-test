create or replace editionable trigger halodb.trg_mir_psr_last_modified before
    insert or update on halodb.mir_psr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_last_modified enable;


-- sqlcl_snapshot {"hash":"92130d830dcac6981e857505afb32be360b9e442","type":"TRIGGER","name":"TRG_MIR_PSR_LAST_MODIFIED","schemaName":"HALODB","sxml":""}