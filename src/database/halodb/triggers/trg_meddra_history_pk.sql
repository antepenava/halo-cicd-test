create or replace editionable trigger halodb.trg_meddra_history_pk before
    insert on halodb.meddra_history
    for each row
begin
    if :new.meddra_history_id is null then
        :new.meddra_history_id := halo.seq_meddra_history_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_meddra_history_pk enable;


-- sqlcl_snapshot {"hash":"b0f2e2906d7e633992188f20137e24ea14165476","type":"TRIGGER","name":"TRG_MEDDRA_HISTORY_PK","schemaName":"HALODB","sxml":""}