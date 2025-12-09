create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_oldpk before
    insert on halodb.gom_rmd_x_rmm
    for each row
begin
    if :new.rxr_id is null then
        select
            halo.gom_rmd_x_rmm_seq.nextval
        into :new.rxr_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_oldpk enable;


-- sqlcl_snapshot {"hash":"6b12ac8331d94d845887c60fedec646ee701f8b3","type":"TRIGGER","name":"TRG_GOM_RMD_X_RMM_OLDPK","schemaName":"HALODB","sxml":""}