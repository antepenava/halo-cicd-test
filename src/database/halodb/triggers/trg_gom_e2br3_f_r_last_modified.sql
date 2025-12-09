create or replace editionable trigger halodb.trg_gom_e2br3_f_r_last_modified before
    insert or update on halodb.gom_e2br3_f_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_f_r_last_modified enable;


-- sqlcl_snapshot {"hash":"98ad5d65b5e389696835eade283617d2ffdf8cee","type":"TRIGGER","name":"TRG_GOM_E2BR3_F_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}