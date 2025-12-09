create or replace editionable trigger halodb.trg_psr_batch_submission_date_special before
    insert on halodb.psr_batch
    for each row
begin
    if :new.submission_date is null then
        :new.submission_date := sysdate;
    end if;
end;
/

alter trigger halodb.trg_psr_batch_submission_date_special enable;


-- sqlcl_snapshot {"hash":"aafad4e890139672870d65bc194eb213ff59d26f","type":"TRIGGER","name":"TRG_PSR_BATCH_SUBMISSION_DATE_SPECIAL","schemaName":"HALODB","sxml":""}