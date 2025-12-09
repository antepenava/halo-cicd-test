create or replace editionable trigger halodb.trg_gom_orgentity_x_study_oldpk before
    insert on halodb.gom_orgentity_x_study
    for each row
begin
    if :new.oxs_id is null then
        select
            halo.gom_orgentity_x_study_seq.nextval
        into :new.oxs_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentity_x_study_oldpk enable;


-- sqlcl_snapshot {"hash":"ba52897617fad1d5491ecbe3ccaa48e67c787a08","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_STUDY_OLDPK","schemaName":"HALODB","sxml":""}