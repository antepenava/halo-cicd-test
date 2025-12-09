create or replace editionable trigger halodb.trg_gom_process_review_comments_last_modified before
    insert or update on halodb.gom_process_review_comments
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_review_comments_last_modified enable;


-- sqlcl_snapshot {"hash":"a40783f158eed0bbb902f5fbeacd354ef3c346cc","type":"TRIGGER","name":"TRG_GOM_PROCESS_REVIEW_COMMENTS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}