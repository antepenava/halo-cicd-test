create or replace editionable trigger halodb.trg_gmdn_ct_hierarchy_last_modified before
    insert or update on halodb.gmdn_ct_hierarchy
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gmdn_ct_hierarchy_last_modified enable;


-- sqlcl_snapshot {"hash":"3ae9092d8bad7611a3112f8494f36af698209f8b","type":"TRIGGER","name":"TRG_GMDN_CT_HIERARCHY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}