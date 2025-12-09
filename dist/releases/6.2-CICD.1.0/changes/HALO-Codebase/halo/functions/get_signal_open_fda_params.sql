-- liquibase formatted sql
-- changeset HALO:1764243451335 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_signal_open_fda_params.sql
-- sqlcl_snapshot src/database/halo/functions/get_signal_open_fda_params.sql:null:7d53d571a9763db3d8f056de5a12c9184ac033d6:create

create or replace function halo.get_signal_open_fda_params (
    p_instance_id in number,
    p_master_id   in number,
    p_revision    in number
) return clob is
/******************************************************************************************************
--  Purpose              : params query to fetch data from Athena
--  Input                : N/A (all products are transferred)
--  Changes:             : Created, Praveen Gupta, 19-Jul-2022
						 : Issue fixing Sudarshan Hegde, 14-Sep-2022 - HLP-2289
                         -- v2, 2023-01-28 PSP, Updated to verify that minimum search criteria are met (product + date) to avoid too big data sets.
                         -- v3, 2023-12-04 PSP, Defaulted drug rule to "Suspect" when blank. Added Active substance in the filters
                         -- v4, 2024-07-15 PSP, Updated to use page 182 (new decicated page for signal detection filters) - HLP-9479 
                         -- v5, 2024-08-09 PSP, HLP-10047, Updated to support config. from other records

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
            format json,
                        'medicinalproduct' value nvl((
                    select
                        json_arrayagg(upper(vw.product) returning clob)
                    from
                        halo.view_products vw
                    where
                        product_id in(
                            select
                                regexp_substr(gpc.child_char4000_1, '[^:]+', 1, level)
                            from
                                gpc
                            connect by
                                regexp_substr(gpc.child_char4000_1, '[^:]+', 1, level) is not null
                        )
                ),
                                                     '[ ]')
            format json,
                        'drugcharacterization' value nvl((
                    select
                        json_arrayagg(regexp_substr(
                            upper(nvl(child_char255_20, 'Suspect')),
                            '[^:]+',
                            1,
                            level
                        ) returning clob)
                    from
                        gpc
                    connect by
                        regexp_substr(child_char255_20, '[^:]+', 1, level) is not null
                ),
                                                         '[ ]')
            format json,
                        'reactionmeddrapt' value nvl((
                    select
                        json_arrayagg(pt_name returning clob)
                    from
                        (
                            select distinct
                                upper(c.meddra_pt_name) pt_name
                            from
                                     halo.gom_process_master x
                                join halo.meddra_x_collection c on c.collection_id = x.master_id
                                                                   and c.collection_revision = x.revision
                                                                   and c.selection_type = 'I' /* Include */
                            where
                                    x.current_revision = 1
                                and nvl(x.master_deactivated, 0) = 0 --and c.meddra_llt_code = nvl(c.event_llt_code, -1)
                                and x.master_id in(
                                    select
                                        regexp_substr(gpc.child_char255_5, '[^:]+', 1, level)
                                    from
                                        gpc
                                    connect by
                                        regexp_substr(gpc.child_char255_5, '[^:]+', 1, level) is not null
                                )
                        )
                ),
                                                     '[ ]')
            format json,
                        'patientsex' value nvl((
                    select
                        json_arrayagg(regexp_substr(
                            upper(nvl(child_char255_28, '')),
                            '[^,]+',
                            1,
                            level
                        ) returning clob)
                    from
                        gpc
                    connect by
                        regexp_substr(child_char255_28, '[^,]+', 1, level) is not null
                ),
                                               '[ ]')
            format json,
                        'patientagegroup' value nvl((
                    select
                        json_arrayagg(regexp_substr(
                            upper(nvl(child_char255_29, '')),
                            '[^,]+',
                            1,
                            level
                        ) returning clob)
                    from
                        gpc
                    connect by
                        regexp_substr(child_char255_29, '[^,]+', 1, level) is not null
                ),
                                                    '[ ]')
            format json,
                        'activesubstancename' value nvl((
                    select
                        json_arrayagg(upper(n.substance_preferred_name) returning clob)
                    from
                        halo.mpd_substance n
                    where
                        n.mpd_substance_id in(
                            select
                                regexp_substr(gpc.child_char4000_6, '[^:]+', 1, level)
                            from
                                gpc
                            connect by
                                regexp_substr(gpc.child_char4000_6, '[^:]+', 1, level) is not null
                        )
                ),
                                                        '[ ]')
            format json, 
                            -- 'case_serious' VALUE NVL(['SERIOUS'])
                        'case_serious' value nvl((
                    select
                        case
                            when upper(child_char255_17) = 'NON-SERIOUS'
                                 and(upper(child_char255_11) = 'YES'
                                     or upper(child_char255_12) = 'YES'
                                     or upper(child_char255_13) = 'YES'
                                     or upper(child_char255_14) = 'YES'
                                     or upper(child_char255_15) = 'YES') then
                                '["SERIOUS","NON-SERIOUS"]'
                            when upper(child_char255_17) = 'NON-SERIOUS' then
                                '["NON-SERIOUS"]'
                            when upper(child_char255_11) = 'YES'
                                 or upper(child_char255_12) = 'YES'
                                 or upper(child_char255_13) = 'YES'
                                 or upper(child_char255_14) = 'YES'
                                 or upper(child_char255_15) = 'YES' then
                                '["SERIOUS"]'
                            else
                                '[]'
                        end
                    from
                        gpc
                ),
                                                 '[]')
            format json returning clob)
        into v_result
        from
            dual;

    else
        v_result := null;
    end if;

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
end get_signal_open_fda_params;
/

