create or replace editionable trigger halodb.trg_gom_e2br3_c_1_10_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_10_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_10_r_last_modified enable;


-- sqlcl_snapshot {"hash":"9ce4721f87aca6967aae793e2159d24932a4421b","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_1_10_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}