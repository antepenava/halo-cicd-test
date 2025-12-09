create or replace editionable trigger halodb.trg_gom_schedule_submission_records_log_last_modified before
    insert or update on halodb.gom_schedule_submission_records_log
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_schedule_submission_records_log_last_modified enable;


-- sqlcl_snapshot {"hash":"96ecee793c154e1140336490d3f151bca68914bb","type":"TRIGGER","name":"TRG_GOM_SCHEDULE_SUBMISSION_RECORDS_LOG_LAST_MODIFIED","schemaName":"HALODB","sxml":""}