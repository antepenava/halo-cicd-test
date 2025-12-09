create or replace editionable trigger halodb.trg_mir_dev_nb_cert_num_last_modified before
    insert or update on halodb.mir_dev_nb_cert_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_nb_cert_num_last_modified enable;


-- sqlcl_snapshot {"hash":"1089192e805d3ac3aa6bf23fc4982b4a0329167f","type":"TRIGGER","name":"TRG_MIR_DEV_NB_CERT_NUM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}