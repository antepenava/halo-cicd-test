create or replace editionable trigger halodb.trg_gom_halo_entities_ins before
    insert on halodb.gom_halo_entities
    for each row
begin
    if :new.entity_id is null then
        :new.entity_id := halo.gom_halo_entities_seq.nextval;
    end if;

    :new.created_date := current_date;
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_halo_entities_ins enable;


-- sqlcl_snapshot {"hash":"4827c340a41d7fe3c039d9c93cd3ef9b9be9f5c0","type":"TRIGGER","name":"TRG_GOM_HALO_ENTITIES_INS","schemaName":"HALODB","sxml":""}