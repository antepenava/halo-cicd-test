create or replace editionable trigger halodb.trg_gom_rmd_x_territory_last_modified before
    insert or update on halodb.gom_rmd_x_territory
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_territory_last_modified enable;


-- sqlcl_snapshot {"hash":"670078352b4826d85f826e8270a3fd40f62466bf","type":"TRIGGER","name":"TRG_GOM_RMD_X_TERRITORY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}