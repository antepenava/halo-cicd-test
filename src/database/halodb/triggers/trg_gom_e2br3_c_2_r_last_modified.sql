create or replace editionable trigger halodb.trg_gom_e2br3_c_2_r_last_modified before
    insert or update on halodb.gom_e2br3_c_2_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_2_r_last_modified enable;


-- sqlcl_snapshot {"hash":"d1fd73c2adb5b2bde027f1ad95cebd41679026d3","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_2_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}