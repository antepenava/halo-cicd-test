create or replace editionable trigger halodb.trg_gom_schedule_insert_update_special before
    insert or update on halodb.gom_schedule
    for each row
begin
    :new.gom_schedule_updated := current_timestamp;
    :new.gom_schedule_user := v('APP_USER');
    if inserting then
        :new.gom_schedule_created := current_timestamp;
    end if;
end;
/

alter trigger halodb.trg_gom_schedule_insert_update_special enable;


-- sqlcl_snapshot {"hash":"f6c45fdc4962a376e81c8be7126ff42433d180bc","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_INSERT_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}