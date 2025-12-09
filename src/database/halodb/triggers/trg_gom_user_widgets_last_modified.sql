create or replace editionable trigger halodb.trg_gom_user_widgets_last_modified before
    insert or update on halodb.gom_user_widgets
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_user_widgets_last_modified enable;


-- sqlcl_snapshot {"hash":"bd54c0654d514ddc646cdfa2c2e59b61b6bac24f","type":"TRIGGER","name":"TRG_GOM_USER_WIDGETS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}