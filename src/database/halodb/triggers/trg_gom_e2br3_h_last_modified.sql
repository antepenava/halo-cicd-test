create or replace editionable trigger halodb.trg_gom_e2br3_h_last_modified before
    insert or update on halodb.gom_e2br3_h
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_h_last_modified enable;


-- sqlcl_snapshot {"hash":"59baa5601a916c326d9dc1a6639663f9943c02d9","type":"TRIGGER","name":"TRG_GOM_E2BR3_H_LAST_MODIFIED","schemaName":"HALODB","sxml":""}