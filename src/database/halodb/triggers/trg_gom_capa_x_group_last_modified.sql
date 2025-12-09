create or replace editionable trigger halodb.trg_gom_capa_x_group_last_modified before
    insert or update on halodb.gom_capa_x_group
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_capa_x_group_last_modified enable;


-- sqlcl_snapshot {"hash":"a9d6cbd3edf00cd371573f10fa22f879412347d5","type":"TRIGGER","name":"TRG_GOM_CAPA_X_GROUP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}