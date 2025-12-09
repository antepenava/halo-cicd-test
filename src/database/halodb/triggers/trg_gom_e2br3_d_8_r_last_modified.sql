create or replace editionable trigger halodb.trg_gom_e2br3_d_8_r_last_modified before
    insert or update on halodb.gom_e2br3_d_8_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_8_r_last_modified enable;


-- sqlcl_snapshot {"hash":"ddafe8f5ac6157a823ae9d5451b2c756571cb4ab","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_8_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}