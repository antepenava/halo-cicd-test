create or replace editionable trigger halodb.trg_gom_process_master_x_assignee_ins before
    insert on halodb.gom_process_master_x_assignee
    for each row
begin
    if :new.gxa_id is null then
        select
            halo.gom_process_master_x_assignee_seq.nextval
        into :new.gxa_id
        from
            sys.dual;

    end if;

    :new.created_date := current_date;
    :new.last_modified_date := current_date;
end;
/

alter trigger halodb.trg_gom_process_master_x_assignee_ins enable;


-- sqlcl_snapshot {"hash":"f945dc65f02eb3dc6db23961a8a72e1bc1d27510","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_ASSIGNEE_INS","schemaName":"HALODB","sxml":""}