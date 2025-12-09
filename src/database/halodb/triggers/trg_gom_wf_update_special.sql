create or replace editionable trigger halodb.trg_gom_wf_update_special before
    insert or update on halodb.gom_wf
    for each row
begin
    :new.wf_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_wf_update_special enable;


-- sqlcl_snapshot {"hash":"ba26d22df265e859d80b46f35822cf393bbc0e66","type":"TRIGGER","name":"TRG_GOM_WF_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}