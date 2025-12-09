-- liquibase formatted sql
-- changeset HALODB:1764246826815 stripComments:false  logicalFilePath:HALO-Codebase\halodb\procedures\gom_check_and_trigger_vw_gom_crs_report_materialized_refresh.sql
-- sqlcl_snapshot src/database/halodb/procedures/gom_check_and_trigger_vw_gom_crs_report_materialized_refresh.sql:null:ff77ed49eaef1a293e146031d002e792c7042532:create

create or replace procedure halodb.gom_check_and_trigger_vw_gom_crs_report_materialized_refresh as
    l_gom_lv_last_crs_record_id number;
    l_gpm_last_crs_record_id    number;
    l_gpm_master_createtime     gom_process_master.master_createtime%type;
begin
    select
        to_number(lv_charval2)
    into l_gom_lv_last_crs_record_id
    from
        gom_lv
    where
            lv_refid = 45
        and lv_charval1 = 'LAST_CRS_RECORD_ID';

    select
        max(crs.master_id),
        max(crs.master_createtime)
    into
        l_gpm_last_crs_record_id,
        l_gpm_master_createtime
    from
        gom_process_master crs
    where
            crs.current_revision = 1
        and crs.master_deactivated = 0
        and crs.master_wf_id = 2581;

    if
        l_gpm_last_crs_record_id != l_gom_lv_last_crs_record_id -- new CRS record got imported
        and ( l_gpm_master_createtime + interval '10' minute ) < current_timestamp -- the import of that bulk of CRS records has fully passed
    then
        dbms_scheduler.create_job(
            job_name   => 'REFRESH_CRS_MV_JOB',
            job_type   => 'PLSQL_BLOCK',
            job_action => 'BEGIN DBMS_MVIEW.REFRESH(''VW_GOM_CRS_REPORT_MATERIALIZED''); END;',
            start_date => systimestamp,
            enabled    => true
        );

        update gom_lv
        set
            lv_charval2 = to_char(l_gpm_last_crs_record_id)
        where
                lv_refid = 45
            and lv_charval1 = 'LAST_CRS_RECORD_ID';

    end if;

end gom_check_and_trigger_vw_gom_crs_report_materialized_refresh;
/

