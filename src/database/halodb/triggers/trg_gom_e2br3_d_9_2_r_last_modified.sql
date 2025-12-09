create or replace editionable trigger halodb.trg_gom_e2br3_d_9_2_r_last_modified before
    insert or update on halodb.gom_e2br3_d_9_2_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_9_2_r_last_modified enable;


-- sqlcl_snapshot {"hash":"db00d40987c5f82b173088b29b5cf8c93c9c47dd","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_9_2_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}