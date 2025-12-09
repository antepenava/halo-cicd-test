-- liquibase formatted sql
-- changeset HALO:1764324111160 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_signal_open_fda_device_params.sql
-- sqlcl_snapshot src/database/halo/functions/get_signal_open_fda_device_params.sql:null:9e6f425c4ca24da43b1f161ea9d2817d7b4c59b0:create

create or replace function halo.get_signal_open_fda_device_params (
    p_instance_id in number,
    p_master_id   in number,
    p_revision    in number
) return clob is
/******************************************************************************************************
--  Purpose              : params query to fetch data from Athena
--  Input                : N/A (all products are transferred)
--  Author :             : Created, Aryan Goel, 11-Dec-2023
                           2024-07-15 PSP, Updated to use page 182 (new decicated page for signal detection filters) - HLP-9479 
                           2024-08-09 PSP, HLP-10047, Updated to support config. from other records

						 
******************************************************************************************************/
    v_result               clob;
    v_errorstring          varchar2(4000);
    v_validate             number;
    l_linkedconfigid       number;
    l_linkedconfigrevision number;
begin
    begin
        select
            child_num_25,
            gom_current_prec_revision(child_num_25)
        into
            l_linkedconfigid,
            l_linkedconfigrevision
        from
            gom_process_child
        where
                child_id = p_master_id
            and child_revision = p_revision;

    exception
        when others then
            l_linkedconfigid := null;
            l_linkedconfigrevision := null;
    end;

    select
        count(1)
    into v_validate
    from
        halo.gom_process_child dsur_conf
    where
            dsur_conf.child_current_revision = 1
        and dsur_conf.page_id = 182
        and dsur_conf.child_id in ( nvl(l_linkedconfigid, p_master_id) )
        and dsur_conf.child_revision = nvl(l_linkedconfigrevision, p_revision)
        and child_date_1 is not null
        and child_date_2 is not null;
                                
    -- Make sure that minimum search criteria are met
    if v_validate > 0 then
        with gpc as (
            select
                *
            from
                halo.gom_process_child dsur_conf
            where
                    dsur_conf.child_current_revision = 1
                and dsur_conf.page_id = 182
                and dsur_conf.child_id in ( nvl(l_linkedconfigid, p_master_id) )
                and dsur_conf.child_revision = nvl(l_linkedconfigrevision, p_revision)
        )
        select
            json_object(
                'startdate' value nvl((
                    select
                        to_char(child_date_1, 'YYYYMMDD')
                    from
                        gpc
                ),
                                      ' ')
            format json,
                        'enddate' value nvl((
                    select
                        to_char(child_date_2, 'YYYYMMDD')
                    from
                        gpc
                ),
                                            ' ')
            format json returning clob)
        into v_result
        from
            dual;

    else
        v_result := null;
    end if;    
    -- v_result
    gom_update_task_notes(
        p_instance_id  => p_instance_id,
        p_flag         => 0,
        p_notes        => 'Query param for result ' || v_result,
        p_pending_jobs => 0
    );

    return v_result;
exception
    when others then
         -- Log Error
        v_errorstring := 'Configuration missing. Could not find value for PV_CLAUSE_WORKFLOW under parameter ORG_WORKFLOWS. '
                         || sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace();

        halo_db_logger.write_log('SIGNAL_OPEN_FDA', 'HALO', 'GET_SIGNAL_OPEN_FDA_PARAMS', 'GET_SIGNAL_OPEN_FDA_PARAMS', 4,
                                 v_errorstring);
        raise;
end get_signal_open_fda_device_params;
/

