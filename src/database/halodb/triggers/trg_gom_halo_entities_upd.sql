create or replace editionable trigger halodb.trg_gom_halo_entities_upd before
    update on halodb.gom_halo_entities
    for each row
begin
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_entities_upd enable;


-- sqlcl_snapshot {"hash":"22de7afcb30149ef0d029975bb4d86613854bd88","type":"TRIGGER","name":"TRG_GOM_HALO_ENTITIES_UPD","schemaName":"HALODB","sxml":""}