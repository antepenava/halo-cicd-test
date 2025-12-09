create or replace editionable trigger halodb.trg_gom_wf_last_modified before
    insert or update on halodb.gom_wf
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_last_modified enable;


-- sqlcl_snapshot {"hash":"87690fc5d98ebcec3b41aa2c658b6a46574eb251","type":"TRIGGER","name":"TRG_GOM_WF_LAST_MODIFIED","schemaName":"HALODB","sxml":""}