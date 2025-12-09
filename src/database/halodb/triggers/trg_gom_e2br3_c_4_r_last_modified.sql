create or replace editionable trigger halodb.trg_gom_e2br3_c_4_r_last_modified before
    insert or update on halodb.gom_e2br3_c_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_4_r_last_modified enable;


-- sqlcl_snapshot {"hash":"53ffab7bac7f5dedf3ef41edf170f658f3df0d11","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_4_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}