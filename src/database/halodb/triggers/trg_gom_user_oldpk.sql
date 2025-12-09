create or replace editionable trigger halodb.trg_gom_user_oldpk before
    insert on halodb.gom_users
    for each row
begin
    if :new.user_id is null then
        select
            halo.gom_user_seq.nextval
        into :new.user_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_user_oldpk enable;


-- sqlcl_snapshot {"hash":"ad7da1d2e77445106510cc160c8755bbb78b085e","type":"TRIGGER","name":"TRG_GOM_USER_OLDPK","schemaName":"HALODB","sxml":""}