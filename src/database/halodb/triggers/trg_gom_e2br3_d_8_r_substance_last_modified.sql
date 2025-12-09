create or replace editionable trigger halodb.trg_gom_e2br3_d_8_r_substance_last_modified before
    insert or update on halodb.gom_e2br3_d_8_r_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_8_r_substance_last_modified enable;


-- sqlcl_snapshot {"hash":"750c9c8e779e553e5f9aea4b2d38d0baae6c220a","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_8_R_SUBSTANCE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}