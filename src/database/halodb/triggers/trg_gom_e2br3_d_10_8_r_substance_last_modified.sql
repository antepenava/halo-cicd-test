create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_substance_last_modified before
    insert or update on halodb.gom_e2br3_d_10_8_r_substance
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_substance_last_modified enable;


-- sqlcl_snapshot {"hash":"e92ddde9afc323a503f441d104165c3fb1cdaa86","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_10_8_R_SUBSTANCE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}