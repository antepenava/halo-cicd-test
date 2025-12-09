create or replace editionable trigger halodb.bi_gom_goals_performance before
    insert on halodb.gom_goals_performance
    for each row
begin
    if :new.id is null then
        select
            halo.gom_goals_performance_seq.nextval
        into :new.id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.bi_gom_goals_performance enable;


-- sqlcl_snapshot {"hash":"83a4c1ab5381e7bd48b9e3f6b011e2dd8afae49a","type":"TRIGGER","name":"BI_GOM_GOALS_PERFORMANCE","schemaName":"HALODB","sxml":""}