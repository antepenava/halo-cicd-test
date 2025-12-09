create or replace editionable trigger halodb.trg_gom_e2br3_c_5_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_5_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_5_1_r_last_modified enable;


-- sqlcl_snapshot {"hash":"9e32122e05ba57f9c6b70967b88dfdadbdab95a3","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_5_1_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}