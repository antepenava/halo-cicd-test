create or replace editionable trigger halodb.trg_mir_contact_info_reporter_last_modified before
    insert or update on halodb.mir_contact_info_reporter
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_contact_info_reporter_last_modified enable;


-- sqlcl_snapshot {"hash":"d14874392c7a9227d759c2bf969e6e9cd60401bb","type":"TRIGGER","name":"TRG_MIR_CONTACT_INFO_REPORTER_LAST_MODIFIED","schemaName":"HALODB","sxml":""}