create or replace editionable trigger halodb.trg_meddra_hierarchy_last_modified before
    insert or update on halodb.meddra_hierarchy
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hierarchy_last_modified enable;


-- sqlcl_snapshot {"hash":"b7b64940d488532b842a37f0b2213407d050c551","type":"TRIGGER","name":"TRG_MEDDRA_HIERARCHY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}