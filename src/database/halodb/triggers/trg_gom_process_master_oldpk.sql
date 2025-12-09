create or replace editionable trigger halodb.trg_gom_process_master_oldpk before
    insert on halodb.gom_process_master
    for each row
begin
    if :new.master_id is null then
        select
            halo.gom_process_master_seq.nextval
        into :new.master_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_oldpk enable;


-- sqlcl_snapshot {"hash":"94f9fc52e4eeb162e7fe81c2888772555ac33f09","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_OLDPK","schemaName":"HALODB","sxml":""}