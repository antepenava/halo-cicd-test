create or replace editionable trigger halodb.trg_gom_users_in_groups_oldpk before
    insert on halodb.gom_users_in_groups
    for each row
begin
    if :new.users_in_groups_id is null then
        select
            halo.gom_users_in_groups_seq.nextval
        into :new.users_in_groups_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_users_in_groups_oldpk enable;


-- sqlcl_snapshot {"hash":"a40a96b4c1f9cdfe84b900494e202412c1d1708a","type":"TRIGGER","name":"TRG_GOM_USERS_IN_GROUPS_OLDPK","schemaName":"HALODB","sxml":""}