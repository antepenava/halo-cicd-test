create or replace editionable trigger halodb.trg_gom_dev_nb_num_last_modified before
    insert or update on halodb.gom_dev_nb_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_nb_num_last_modified enable;


-- sqlcl_snapshot {"hash":"9dcff9bcb7f8a30c4ea113a66bb0a2ce76b0c5a1","type":"TRIGGER","name":"TRG_GOM_DEV_NB_NUM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}