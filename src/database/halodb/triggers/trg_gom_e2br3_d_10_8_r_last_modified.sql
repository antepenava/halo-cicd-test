create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_last_modified before
    insert or update on halodb.gom_e2br3_d_10_8_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_last_modified enable;


-- sqlcl_snapshot {"hash":"20f85c0370218a26c8a5c22523d3264952a35bec","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_10_8_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}