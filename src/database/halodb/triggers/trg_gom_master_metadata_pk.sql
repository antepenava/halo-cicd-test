create or replace editionable trigger halodb.trg_gom_master_metadata_pk before
    insert on halodb.gom_master_metadata
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_master_metadata_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_master_metadata_pk enable;


-- sqlcl_snapshot {"hash":"6fc95c54ab9743a42a6f56e3e70dab0bd142213f","type":"TRIGGER","name":"TRG_GOM_MASTER_METADATA_PK","schemaName":"HALODB","sxml":""}