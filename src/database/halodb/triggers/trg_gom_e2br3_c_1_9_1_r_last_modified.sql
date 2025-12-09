create or replace editionable trigger halodb.trg_gom_e2br3_c_1_9_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_9_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_9_1_r_last_modified enable;


-- sqlcl_snapshot {"hash":"91abb8529e6c881b8ff8dad797a886690e6fb5fb","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_1_9_1_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}