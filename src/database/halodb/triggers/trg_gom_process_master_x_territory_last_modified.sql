create or replace editionable trigger halodb.trg_gom_process_master_x_territory_last_modified before
    insert or update on halodb.gom_process_master_x_territory
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_territory_last_modified enable;


-- sqlcl_snapshot {"hash":"c29ce753dc88d6964d825ce1ac72578ff51b7123","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_TERRITORY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}