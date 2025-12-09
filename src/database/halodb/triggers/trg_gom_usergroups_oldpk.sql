create or replace editionable trigger halodb.trg_gom_usergroups_oldpk before
    insert on halodb.gom_usergroups
    for each row
begin
    if :new.usergroup_id is null then
        select
            halo.gom_usergroups_seq.nextval
        into :new.usergroup_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_usergroups_oldpk enable;


-- sqlcl_snapshot {"hash":"2837d85f97ccff6ed311c1df6ecfd3e8e475974c","type":"TRIGGER","name":"TRG_GOM_USERGROUPS_OLDPK","schemaName":"HALODB","sxml":""}