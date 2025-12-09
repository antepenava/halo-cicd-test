create or replace editionable trigger halodb.trg_mir_dev_nb_id_num_last_modified before
    insert or update on halodb.mir_dev_nb_id_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_nb_id_num_last_modified enable;


-- sqlcl_snapshot {"hash":"daaa957325e005911b3af1eeb5ed757d20efc537","type":"TRIGGER","name":"TRG_MIR_DEV_NB_ID_NUM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}