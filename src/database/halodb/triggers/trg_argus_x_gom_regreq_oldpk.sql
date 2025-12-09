create or replace editionable trigger halodb.trg_argus_x_gom_regreq_oldpk before
    insert on halodb.sdb_x_gom_regreq
    for each row
begin
    if :new.id is null then
        select
            halo.argus_x_gom_regreq_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_argus_x_gom_regreq_oldpk enable;


-- sqlcl_snapshot {"hash":"35900c0ff50b29ea1dfceb35ab982925e536b917","type":"TRIGGER","name":"TRG_ARGUS_X_GOM_REGREQ_OLDPK","schemaName":"HALODB","sxml":""}