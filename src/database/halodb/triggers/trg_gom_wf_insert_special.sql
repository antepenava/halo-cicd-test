create or replace editionable trigger halodb.trg_gom_wf_insert_special before
    insert on halodb.gom_wf
    for each row
begin
    :new.wf_createtime := current_date;
end;
/

alter trigger halodb.trg_gom_wf_insert_special enable;


-- sqlcl_snapshot {"hash":"e003cffc5c1db95d21684f0fa418c660939c1f94","type":"TRIGGER","name":"TRG_GOM_WF_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}