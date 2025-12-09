create or replace editionable trigger halodb.trg_gom_halo_api_upd before
    update on halodb.gom_halo_api
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_api_upd enable;


-- sqlcl_snapshot {"hash":"a4dd692e11c6cc7570da29e0b351cd0c6e51c23a","type":"TRIGGER","name":"TRG_GOM_HALO_API_UPD","schemaName":"HALODB","sxml":""}