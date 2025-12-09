create or replace editionable trigger halodb.trg_imdrf_last_modified before
    insert or update on halodb.imdrf
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_imdrf_last_modified enable;


-- sqlcl_snapshot {"hash":"f493cc278dd5c6a37607f57bec6a5297a0587c30","type":"TRIGGER","name":"TRG_IMDRF_LAST_MODIFIED","schemaName":"HALODB","sxml":""}