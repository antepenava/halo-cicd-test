create or replace editionable trigger halodb.trg_gom_e2br3_d_7_1_r_last_modified before
    insert or update on halodb.gom_e2br3_d_7_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_7_1_r_last_modified enable;


-- sqlcl_snapshot {"hash":"0b80442aea42036f387a261992ab483e2ecc10bc","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_7_1_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}