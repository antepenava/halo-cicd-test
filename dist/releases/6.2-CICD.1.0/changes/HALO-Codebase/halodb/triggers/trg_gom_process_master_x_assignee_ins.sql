-- liquibase formatted sql
-- changeset HALODB:1764329811626 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_assignee_ins.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_assignee_ins.sql:null:659d50aead6f783cecbb8c2a24dddab6d3df2491:create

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

