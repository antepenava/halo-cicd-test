create or replace editionable trigger halodb.trg_mir_psr_id_last_modified before
    insert or update on halodb.mir_psr_id
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_id_last_modified enable;


-- sqlcl_snapshot {"hash":"0d6bf96033b069c849344e6ba35a2f440693ec38","type":"TRIGGER","name":"TRG_MIR_PSR_ID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}