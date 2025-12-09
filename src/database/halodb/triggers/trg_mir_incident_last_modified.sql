create or replace editionable trigger halodb.trg_mir_incident_last_modified before
    insert or update on halodb.mir_incident
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_incident_last_modified enable;


-- sqlcl_snapshot {"hash":"957996314ce0e5a8aa2a0e7a14592f790eb5a178","type":"TRIGGER","name":"TRG_MIR_INCIDENT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}