-- liquibase formatted sql
-- changeset HALODB:1764329883077 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_trend_batch_report_type_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_trend_batch_report_type_special.sql:null:6c12ff4e1c08b3a9d61b299ba648a7682d00b8d0:create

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

