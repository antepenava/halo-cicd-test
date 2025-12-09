create or replace editionable trigger halodb.trg_gom_es_oldpk before
    insert on halodb.gom_es
    for each row
begin
    if :new.es_id is null then
        select
            halo.gom_es_seq.nextval
        into :new.es_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_es_oldpk enable;


-- sqlcl_snapshot {"hash":"e857fa0effe71d389d9f167abe93842d339e2b47","type":"TRIGGER","name":"TRG_GOM_ES_OLDPK","schemaName":"HALODB","sxml":""}