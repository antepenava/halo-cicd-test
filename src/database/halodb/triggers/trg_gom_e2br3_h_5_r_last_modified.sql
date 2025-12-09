create or replace editionable trigger halodb.trg_gom_e2br3_h_5_r_last_modified before
    insert or update on halodb.gom_e2br3_h_5_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_5_r_last_modified enable;


-- sqlcl_snapshot {"hash":"a6ac9c0bbca308d85a2bdf1e807ec9042da3298b","type":"TRIGGER","name":"TRG_GOM_E2BR3_H_5_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}