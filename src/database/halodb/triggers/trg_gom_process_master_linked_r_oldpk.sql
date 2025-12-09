create or replace editionable trigger halodb.trg_gom_process_master_linked_r_oldpk before
    insert on halodb.gom_process_master_linked_records
    for each row
begin
    if :new.id is null then
        select
            halo.gom_process_master_linked_records_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_linked_r_oldpk enable;


-- sqlcl_snapshot {"hash":"8cf43aeb9f12945100107088d11333515a1095b0","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_LINKED_R_OLDPK","schemaName":"HALODB","sxml":""}