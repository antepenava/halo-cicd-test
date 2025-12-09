create or replace editionable trigger halodb.trg_gom_master_metadata_special before
    insert on halodb.gom_master_metadata
    for each row
begin
    :new.create_time := current_timestamp;
end;
/

alter trigger halodb.trg_gom_master_metadata_special enable;


-- sqlcl_snapshot {"hash":"b770b2a39eb5d8cc4b07af59bd7e5408775441c8","type":"TRIGGER","name":"TRG_GOM_MASTER_METADATA_SPECIAL","schemaName":"HALODB","sxml":""}