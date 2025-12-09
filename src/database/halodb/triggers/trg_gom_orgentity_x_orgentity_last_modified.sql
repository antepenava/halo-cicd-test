create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_last_modified before
    insert or update on halodb.gom_orgentity_x_orgentity
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_last_modified disable;


-- sqlcl_snapshot {"hash":"3ebeef16d8ae25e3f52125d3512a678d78c3d745","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_ORGENTITY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}