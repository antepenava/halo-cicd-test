create or replace editionable trigger halodb.trg_gom_process_master_x_keywords_special before
    insert on halodb.gom_process_master_x_keywords
    for each row
begin
    :new.create_time := current_timestamp;
    :new.modified_time := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_keywords_special enable;


-- sqlcl_snapshot {"hash":"24746a860f5438493d09e615ba59f6346361bd4d","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_KEYWORDS_SPECIAL","schemaName":"HALODB","sxml":""}