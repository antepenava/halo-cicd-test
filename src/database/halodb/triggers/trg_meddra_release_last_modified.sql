create or replace editionable trigger halodb.trg_meddra_release_last_modified before
    insert or update on halodb.meddra_release
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_release_last_modified enable;


-- sqlcl_snapshot {"hash":"e2dc6a23d2d1bf498d06167dced3cd208870f151","type":"TRIGGER","name":"TRG_MEDDRA_RELEASE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}