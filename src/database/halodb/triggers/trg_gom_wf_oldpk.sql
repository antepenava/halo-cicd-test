create or replace editionable trigger halodb.trg_gom_wf_oldpk before
    insert on halodb.gom_wf
    for each row
begin
    if :new.wf_id is null then
        select
            halo.gom_wf_id_seq.nextval
        into :new.wf_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_wf_oldpk enable;


-- sqlcl_snapshot {"hash":"0044bbb162e6e4d3e08c142546bcfffb61946fb2","type":"TRIGGER","name":"TRG_GOM_WF_OLDPK","schemaName":"HALODB","sxml":""}