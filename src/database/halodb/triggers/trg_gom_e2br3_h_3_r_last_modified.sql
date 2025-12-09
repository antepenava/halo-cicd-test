create or replace editionable trigger halodb.trg_gom_e2br3_h_3_r_last_modified before
    insert or update on halodb.gom_e2br3_h_3_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_3_r_last_modified enable;


-- sqlcl_snapshot {"hash":"39438ba01c19e1b7e2bc3fd72a2cd7b520ac9154","type":"TRIGGER","name":"TRG_GOM_E2BR3_H_3_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}