create or replace editionable trigger halodb.trg_gom_schedule_insert_update before
    insert or update on halodb.gom_schedule
    for each row
begin
    if inserting then
        :new.gom_schedule_updated := current_date;
        :new.gom_schedule_user := v('APP_USER');
        :new.gom_schedule_created := current_date;
    elsif updating then
        :new.gom_schedule_updated := current_date;
        :new.gom_schedule_user := v('APP_USER');
    end if;
end;
/

alter trigger halodb.trg_gom_schedule_insert_update enable;


-- sqlcl_snapshot {"hash":"6e41d453c8c303ffa978c09e781e4a8abac88626","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_INSERT_UPDATE","schemaName":"HALODB","sxml":""}