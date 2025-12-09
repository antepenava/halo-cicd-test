create or replace editionable trigger halodb.trg_gom_e2br3_d_9_4_r_last_modified before
    insert or update on halodb.gom_e2br3_d_9_4_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_9_4_r_last_modified enable;


-- sqlcl_snapshot {"hash":"b642e4d6d9679c0bb168f23b444a9c3634d0a3b6","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_9_4_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}