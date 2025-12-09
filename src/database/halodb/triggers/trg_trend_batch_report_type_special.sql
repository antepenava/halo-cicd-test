create or replace editionable trigger halodb.trg_trend_batch_report_type_special before
    insert or update on halodb.trend_batch
    for each row
begin
    update gom_process_master m
    set
        master_type = (
            select
                lv_numval1
            from
                gom_lv,
                gom_wf
            where
                    lv_refid = 10
                and lv_sortorder = :new.report_type
                and lv_numval2 = wf_id
                and wf_name = 'Device Trend Report'
        )
    where
            m.master_id = :new.master_id
        and m.revision = :new.revision;

exception
    when others then
        null;
end;
/

alter trigger halodb.trg_trend_batch_report_type_special enable;


-- sqlcl_snapshot {"hash":"84fba3faf2ecf5d6ed9ba0b28067584c7879a86f","type":"TRIGGER","name":"TRG_TREND_BATCH_REPORT_TYPE_SPECIAL","schemaName":"HALODB","sxml":""}