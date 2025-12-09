-- liquibase formatted sql
-- changeset HALO:1764246403534 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_revision_per_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_revision_per_line_import_old_v1.sql:null:4102e38e0a4ad13fff0826fa9a123e26a5a25ffd:create

create or replace package body halo.pkg_mart_revision_per_line_import_old_v1 as

    procedure proc_incr_load is
/******************************************************************************
   NAME:       PROC_INCR_LOAD
   PURPOSE:    ETL Procedure for data refresh in Product table ICSR_REVISION_PER_LINE
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
   2.0        2025/01/13  HB      2. HLP-10961 Updated the logic for case_intake_id column pass master_id insted of linked_master_id
******************************************************************************/
        v_db_object     varchar2(4000) := 'PKG_MART_REVISION_PER_LINE_IMPORT.PROC_INCR_LOAD';
        type master_data_type is record (
                master_id halo.gom_process_master.master_id%type,
                revision  halo.gom_process_master.revision%type,
                entity_id halo.gom_process_master.entity_id%type
        );
        type master_list is
            table of master_data_type;
        fetch_size      number;
        v_last_run      timestamp(6);
        v_current_run   timestamp(6);
        v_master_list   master_list;
        v_rows_affected number;
        e_errors        number;
        e_errno         number;
        e_msg           varchar2(4000);
        e_idx           number;
        d_rows_affected number := 0;
        cursor master_id_list (
            p_entity_id number
        ) is
        select
            dref.master_id,
            dref.revision,
            dref.entity_id
        from
--            HALO.GOM_PROCESS_MASTER
            halo.dimension_refresh dref
        where
                dref.master_coreprocess = 1
            and dref.entity_id = p_entity_id;
--                enty_data.entity_id;
--            AND LAST_MODIFIED_DATE >= V_LAST_RUN;
    begin
        gom_set_session_tz;
--    EXECUTE IMMEDIATE v_set_seeeion;
        for enty_data in (
            select
                entity_id
            from
                gom_halo_all_entity_ids
        ) loop
      -- Set context. This ensures that data are pulled for a specific entity
            halo_ctx.set_context(
                p_name  => 'halo_entity_id',
                p_value => enty_data.entity_id
            );
            fetch_size := 0;
            v_last_run := null;
            v_current_run := null;
            begin
                select
                    to_number(value)
                into fetch_size
                from
                    halo.dimension_configuration
                where
                        upper(parameter) = 'ICSR_DATA_FETCH_LMT'
                    and entity_id = 1;

            exception
                when others then
                    proc_mart_error_log('ERROR WHILE FETCHING FETCH SIZE FROM dimension_configuration TABLE '
                                        || ' '
                                        || sqlerrm
                                        || ' '
                                        || sqlcode
                                        || ' '
                                        || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);

                    return;
            end;

--        BEGIN
--            SELECT
--                TO_TIMESTAMP(value)
--            INTO V_LAST_RUN
--            FROM
--                halo.dimension_configuration
--            WHERE
--                PARAMETER = 'ICSR_REV_PL_LAST_RUN'
--				AND ENTITY_ID = enty_data.ENTITY_ID;
--        EXCEPTION
--		WHEN NO_DATA_FOUND THEN
--          INSERT INTO halo.dimension_configuration
--                (PARAMETER, VALUE, ENTITY_ID) VALUES ('ICSR_REV_PL_LAST_RUN', TO_CHAR((CURRENT_TIMESTAMP-INTERVAL '10' YEAR), 'DD-MM-YY HH24:MI:SS'),enty_data.ENTITY_ID)
--                RETURNING CURRENT_TIMESTAMP-INTERVAL '10' YEAR INTO V_LAST_RUN;
--            WHEN OTHERS THEN
--                PKG_MART_REVISION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING LAST RUN DATE FROM dimension_configuration TABLE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE,V_DB_OBJECT, enty_data.entity_id);
--
--                RETURN;
--        END;
    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
--        BEGIN
--            SELECT
--               -- TO_TIMESTAMP(TO_CHAR(SYSTIMESTAMP, 'DD-MM-YY HH:MI:SS AM'))
--				--TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
--                systimestamp
--            INTO V_CURRENT_RUN
--            FROM
--                DUAL;
--
--        EXCEPTION
--            WHEN OTHERS THEN
--                PKG_MART_REVISION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING CURRENT DATE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE,V_DB_OBJECT, enty_data.entity_id);
--
--                RETURN;
--        END;
    /***********************START OF MERGE************/
            proc_mart_activity_log('ACTIVITY STATUS : START INCREMENTAL for ' || v_db_object, enty_data.entity_id);
            open master_id_list(enty_data.entity_id);
            loop
                fetch master_id_list
                bulk collect into v_master_list limit fetch_size;
       -- EXIT WHEN MASTER_ID_LIST%NOTFOUND;
                exit when v_master_list.count = 0;
                begin
                    forall indx in v_master_list.first..v_master_list.last save exceptions
                        merge into halo.icsr_revision_per_line tgt
                        using (
                            select
                                gpm.master_id                                                  as incident_master_id,
                                (
                                    select
                                        gpm1.master_title
                                    from
                                        halo.gom_process_master gpm1
                                    where
                                            nvl(gpm1.master_deactivated, 0) = 0
                                        and gpm1.current_revision = 1
                                        and gpm1.master_id = gpm.master_orgentity_id
                                )                                                              as master_orgentity_id,
                                (
                                    select
                                        listagg(distinct gpml.master_id, '; ' on overflow truncate '...' without count) within group(  --change as per v5.0
                                        order by
                                            gpml.linked_master_id
                                        )
                                    from
                                        halo.gom_process_master_linked_records gpml
                                    where
                                            gpml.linked_master_id = gpm.master_id  --gpml.master_id = gpm.master_id -  HLP 10961
                                        and gpml.revision = gpm.revision
                                        and gpml.entity_id = gpm.entity_id
--            AND gpml.link_type_id in (2,3)
                                        and exists (
                                            select
                                                gl.lv_numval1
                                            from
                                                halo.gom_lv gl
                                            where
                                                    gl.lv_refid = 111
                                                and ( upper(lv_charval1) like '%FOLLOW-UP CASE%'
                                                      or upper(lv_charval1) like '%DUPLICATE CASE%' )
                                                and gl.lv_numval1 = gpml.link_type_id
                                        )
                                        and exists (
                                            select
                                                gpm1.master_id
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    gpm1.master_coreprocess = 1
                                                and gpm1.master_id = gpml.linked_master_id
                                        )
                                )                                                              as case_intake_id,
                                gpm.revision                                                   as record_revision,
                                (
                                    select
                                        gwf1.wf_name
                                    from
                                        halo.gom_wf gwf1
                                    where
                                        gwf1.wf_id = gpm.master_wf_id
                                )                                                              as workflow,
                                decode(gpm.master_workflow_complete, 1, 'YES', 'NO')           as revision_complete,
                                decode(gpm.master_approved_revision, 1, 'Y', 'N')              as latest_completed_revision,
                                decode(gpm.current_revision, 1, 'YES', 'NO')                   as latest_revision,
                                case
                                    when gwti.wf_task_instance_completed = 0 then
                                        (
                                            select
                                                gwt.wf_task_name
                                            from
                                                halo.gom_wf_tasks gwt
                                            where
                                                gwt.wf_task_id = gwti.wf_task_instance_taskid
                                        )
                                    else
                                        'COMPLETED'
                                end                                                            as current_workflow_state,
                                (
                                    select
                                        gu.usergroup_name
                                    from
                                        halo.gom_wf_tasks   gwt,
                                        halo.gom_usergroups gu
                                    where
                                            gwt.wf_task_assignment_1 = gu.usergroup_id
                                        and gwt.wf_task_id = gwti.wf_task_instance_taskid
                                )                                                              as assigned_group,
--    (
--        SELECT
--            gu.user_fullname
--        FROM
--            halo.gom_users gu
--        WHERE
--            gu.user_login_id = gwti.wf_task_instance_login_user_id

--    )
                                gpm.master_user_id                                             as assigned_user,
                                to_char(gwti.wf_task_instance_dueby, 'DD-MON-YYYY hh24:MI:SS') as incident_wf_task_due_date,  --updated
                                to_char(gpm.last_modified_date, 'DD-MON-YYYY hh24:MI:SS')      as incident_last_modified_date,  --updated
                                decode(gpm.master_deactivated, 1, 'YES', 'NO')                 as record_revision_deactivated,
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_lv lk
                                    where
                                            lk.lv_refid = 504
                                        and lk.lv_numval1 = gec.c_1_11_1
                                )                                                              as incident_sender_nullification,
                                gec.c_1_11_2                                                   as incident_sender_nullification_reason
                                ,
                                gpm.master_priority                                            as incident_priority,
                                gec.c_1_1                                                      as sender_unique_case_id,
                                decode(gec.invalid_case, null, 'NO', 'YES')                    as case_nonvalid,
                                gpm.source_system_ref                                          as company_number,
                                gec.c_1_8_1                                                    as sender_wwucid,
                                (
                                    select
                                        glv1.lv_charval1
                                    from
                                        halo.gom_lv glv1
                                    where
                                            glv1.lv_refid = 500
                                        and glv1.lv_numval1 = gec.c_1_3
                                )                                                              as case_type,   --change as per v3.0
                                (
                                    select
                                        glv1.lv_charval1
                                    from
                                        halo.gom_lv glv1
                                    where
                                            glv1.lv_refid = 10
                                        and glv1.lv_numval1 = gpm.master_type
                                )                                                              as report_type, --change as per v3.0
                            --GEC.C_1_5
                                case
                                    when upper(gec.c_1_5) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                               'NASK', 'NINF', 'PINF' ) then
                                        gec.c_1_5
                                    when regexp_like ( gec.c_1_5,
                                                       '^[[:digit:]]+$' ) then
                                            case
                                                when length(gec.c_1_5) = 8  then
                                                    to_char(to_date(gec.c_1_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(gec.c_1_5) = 14 then
                                                    to_char(to_date(gec.c_1_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                when length(gec.c_1_5) = 6  then
                                                    to_char(to_date(gec.c_1_5, 'YYYYMM'), 'MON-YYYY')
                                                when length(gec.c_1_5) = 4  then
                                                    to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                                            end
                                    else
                                        null
                                end                                                            as incident_latest_receipt_date,
                            --GEC.C_1_4
                                case
                                    when upper(gec.c_1_4) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                               'NASK', 'NINF', 'PINF' ) then
                                        gec.c_1_4
                                    when regexp_like ( gec.c_1_4,
                                                       '^[[:digit:]]+$' ) then
                                            case
                                                when length(gec.c_1_4) = 8  then
                                                    to_char(to_date(gec.c_1_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(gec.c_1_4) = 14 then
                                                    to_char(to_date(gec.c_1_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                when length(gec.c_1_4) = 6  then
                                                    to_char(to_date(gec.c_1_4, 'YYYYMM'), 'MON-YYYY')
                                                when length(gec.c_1_5) = 4  then
                                                    to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                                            end
                                    else
                                        null
                                end                                                            as incident_initial_receipt_date,
                                to_char(gpm.master_createtime, 'DD-MON-YYYY hh24:MI:SS')       as record_createtime, --updated
                                gpm.master_created_by                                          as created_by_user,
--    (
--        SELECT
--            gu.user_fullname
--        FROM
--            halo.gom_users gu
--        WHERE
--            gu.user_login_id = gpm.master_user_id
--    )                                                AS last_updated_user,
                                gwti.wf_task_instance_login_user_id                            as last_task_completed_user,
                ---
--    CASE
--        WHEN gpm.master_wf_id != 901 THEN
--            gec.c_1_2
--        ELSE
--            (
--                SELECT
--                    MAX(gec1.c_1_2) c_1_2
--                FROM
--                    halo.gom_process_master                gpm1,
--                    halo.gom_process_master_linked_records gpmlr,
--                    halo.gom_e2br3_c                       gec1
--                WHERE
--                        gpmlr.master_id = gpm.master_id
--                    AND gpmlr.linked_master_id != gpmlr.master_id
--                    AND gpmlr.linked_master_id = gec1.master_id
--                    AND gpm.master_coreprocess = 1
--                    AND gpm1.master_id = gec1.master_id
--                    AND gpm1.revision = gec1.revision
--                    AND gpm1.master_wf_id IN ( 1, 1882, 2, 3 )
--            )
--    END
                                case
                                    when gpm.master_wf_id != 901 then
                                        to_char(gec.c_1_2, 'DD-MON-YYYY hh24:MI:SS')
                                    else
                                        (
                                            select
--                    MAX(gme2c.c_1_2)
                                                listagg(distinct to_char(gme2c.c_1_2, 'DD-MON-YYYY hh24:MI:SS'),
                                                                 '; ') within group(
                                                order by
                                                    gme2c.master_id
                                                )
                                            from
                                                halo.gom_process_master_linked_records gpml
                                                left join halo.gom_e2br3_c                       gme2c on gpml.linked_master_id = gme2c.master_id
                                            where
                                                    gpml.master_id = gpm.master_id
                                                and gpml.revision = gpm.revision
                                                and gpml.entity_id = gpm.entity_id
                                                and exists (
                                                    select
                                                        gl.lv_numval1
                                                    from
                                                        halo.gom_lv gl
                                                    where
                                                            gl.lv_refid = 111
                                                        and ( upper(lv_charval1) like '%FOLLOW-UP CASE%'
                                                              or upper(lv_charval1) like '%DUPLICATE CASE%' )
                                                        and gl.lv_numval1 = gpml.link_type_id
                                                )
                                                and exists (
                                                    select
                                                        gpm1.master_id
                                                    from
                                                        halo.gom_process_master gpm1
                                                    where
                                                            gpm1.master_coreprocess = 1
                                                        and gpm1.master_id = gpml.linked_master_id
                                                        and gpm1.entity_id = gpml.entity_id
                                                )
                                        )
                                end                                                            as affiliate_latest_receipt_date,  --updated
                                gec.c_1_7                                                      as incident_expedited_report,
                                (
                                    select
                                        glv.lv_charval1
                                    from
                                        halo.gom_lv glv
                                    where
                                            glv.lv_refid = 506
                                        and glv.lv_numval1 = gec.c_5_4
                                )                                                              as study_type, --change as per v3.0
                                gec.c_5_3                                                      as study_number,
                                (
                                    select
                                        listagg(c_5_1_r_2
                                                || ': '
                                                || c_5_1_r_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gec51r.id
                                        )
                                    from
                                        halo.gom_e2br3_c_5_1_r gec51r
                                    where
                                            gec51r.master_id = gpm.master_id
                                        and gec51r.revision = gpm.revision
                                        and gec51r.c_5_1_r_1 is not null
                                    group by
                                        gec51r.master_id,
                                        gec51r.revision
                                )                                                              as study_registration_number,
                                gec.study_arm                                                  as study_arm,
                                decode(geh.case_ser_calculated, 'Serious', 'Yes', 'No')        as case_ser_calculated,
                                case
                                    when nvl((
                                        select
                                            max(
                                                case
                                                    when upper(gec_iv.e_i_3_2a) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2b) = 'TRUE' then
                                                        1
                                                    else
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_e gec_iv
                                        where
                                                gec_iv.master_id = gpm.master_id
                                            and gec_iv.revision = gpm.revision
                                        group by
                                            gec_iv.master_id,
                                            gec_iv.revision
                                    ),
                                             0) = 1 then
                                        'YES'
                                    else
                                        'NO'
                                end                                                            as event_fatal_or_lt, --changed
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when upper(gec_iv.e_i_3_2a) = 'TRUE' then
                                                        2
                                                    when upper(gec_iv.e_i_3_2b) = 'TRUE' then
                                                        2
                                                    when upper(gec_iv.e_i_3_2c) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2d) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2e) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2f) = 'TRUE' then
                                                        1
                                                    else
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_e gec_iv
                                        where
                                                gec_iv.master_id = gpm.master_id
                                            and gec_iv.revision = gpm.revision
                                        group by
                                            gec_iv.master_id,
                                            gec_iv.revision
                                    ),
                                        0),
                                    2,
                                    'SERIOUS (F-LT)',
                                    1,
                                    'SERIOUS (NON-F-LT)',
                                    'NON-SERIOUS'
                                )                                                              as incident_event_seriousness,
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '3' then
                                                        0
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                        2
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                        1
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_g_k_9_i gegk9i_i
                                        where
                                                gegk9i_i.master_id = gpm.master_id
                                            and gegk9i_i.revision = gpm.revision
                                    ),
                                        0),
                                    2,
                                    'UNLISTED',
                                    1,
                                    'LISTED',
                                    'UNKNOWN'
                                )                                                              as case_listedness,
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when gegk9i_i.g_k_9_i_2_r_3 = 'RELATED' then
                                                        1
                                                    else
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_g_k_9_i gegk9i_i
                                        where
                                                gegk9i_i.master_id = gpm.master_id
                                            and gegk9i_i.revision = gpm.revision
                                    ),
                                        0),
                                    1,
                                    'RELATED',
                                    'UNRELATED'
                                )                                                              as case_causality,
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when upper(gec_iv.e_i_8) = 'TRUE' then
                                                        1
                                                    else
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_e gec_iv
                                        where
                                                gec_iv.master_id = gpm.master_id
                                            and gec_iv.revision = gpm.revision
                                        group by
                                            gec_iv.master_id,
                                            gec_iv.revision
                                    ),
                                        0),
                                    1,
                                    'YES',
                                    'NO'
                                )                                                              as hcp_confirmed_event,
                                (
                                    select
                                        listagg(distinct gee_i.e_i_9, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            seq_num
                                        )
                                    from
                                        halo.gom_e2br3_e gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_country,
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_e2br3_c_2_r gec2r_i,
                                        halo.gom_lv          lk
                                    where
                                            gec2r_i.master_id = gpm.master_id
                                        and gec2r_i.revision = gpm.revision
                                        and gec2r_i.c_2_r_3 = lk.lv_charval2
                                        and lk.lv_refid = 1
                                        and nvl(gec2r_i.c_2_r_5, 0) = 1
                                        and rownum <= 1
                                )                                                              as reporter_country_primary,
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_e2br3_c_2_r gec2r_i,
                                        halo.gom_lv          lk
                                    where
                                            gec2r_i.master_id = gpm.master_id
                                        and gec2r_i.revision = gpm.revision
                                        and gec2r_i.c_2_r_4 = to_char(lk.lv_numval1)
                                        and lk.lv_refid = 507
                                        and nvl(gec2r_i.c_2_r_5, 0) = 1
                                        and rownum <= 1
                                )                                                              as reporter_qualification_primary,
                                decode(gec.hcpreported, 0, 'NO', 1, 'YES',
                                       2, 'NA', 3, 'UNKNOWN', null)                            as reporter_hcp_reported_primary,
                                ge2b3d.d_2_2a                                                  as patient_age,
                                (
                                    select
                                        lk.lv_charval2
                                    from
                                        halo.gom_lv lk
                                    where
                                            lk.lv_refid = 516
                                        and to_char(lk.lv_charval1) = ge2b3d.d_2_2b
                                )                                                              as patient_age_unit,
--                                (
--                                    SELECT
--                                        lk.lv_charval1
--                                    FROM
--                                        halo.gom_lv lk
--                                    WHERE
--                                            lk.lv_refid = 511
--                                        AND to_char(lk.lv_numval1) = ge2b3d.d_5
--                                )

                                (
                                    select
                                        case
                                            when gl.lv_refid = 501 then
                                                gl.lv_charval2
                                            when gl.lv_refid = 511 then
                                                gl.lv_charval1
                                        end
                                    from
                                        halo.gom_lv gl
                                    where
                                        gl.lv_refid in ( 501, 511 )
                                        and ( to_char(gl.lv_numval1) = ge2b3d.d_5
                                              or gl.lv_charval1 = ge2b3d.d_5 )
                                )                                                              as patient_gender,
                                ge2b3d.d_1_1_4                                                 as patient_investigation_number,
--                            CASE
--                                WHEN LENGTH(SUBSTR(GE2B3D.D_2_1, 1, 8)) = 8
--                                     AND LENGTH(TRIM(TRANSLATE(SUBSTR(GE2B3D.D_2_1, 1, 8),
--                                                               ' +-.0123456789',
--                                                               ' '))) IS NULL THEN
--                                    SUBSTR(GE2B3D.D_2_1, 1, 8)
--                            END
                                case
                                    when upper(ge2b3d.d_2_1) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                  'NASK', 'NINF', 'PINF' ) then
                                        ge2b3d.d_2_1
                                    when regexp_like ( ge2b3d.d_2_1,
                                                       '^[[:digit:]]+$' ) then
                                            case
                                                when length(ge2b3d.d_2_1) = 8  then
                                                    to_char(to_date(ge2b3d.d_2_1, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(ge2b3d.d_2_1) = 14 then
                                                    to_char(to_date(ge2b3d.d_2_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                when length(ge2b3d.d_2_1) = 6  then
                                                    to_char(to_date(ge2b3d.d_2_1, 'YYYYMM'), 'MON-YYYY')
                                                when length(ge2b3d.d_2_1) = 4  then
                                                    to_char(to_date(ge2b3d.d_2_1, 'YYYY'), 'YYYY')
                                            end
                                    else
                                        null
                                end                                                            as patient_dob,
                                (
                                    select
                                        lv_charval1
                                    from
                                        halo.gom_lv lk
                                    where
                                            lk.lv_refid = 510
                                        and lk.lv_numval1 = ge2b3d.d_2_3
                                )                                                              as patient_age_group,
                                decode(ge2b3d.is_pregnant, 1, 'Yes', 'No')                     as pregnant,
--                            CASE
--                                WHEN LENGTH(SUBSTR(GE2B3D.D_9_1, 1, 8)) = 8
--                                     AND LENGTH(TRIM(TRANSLATE(SUBSTR(GE2B3D.D_9_1, 1, 8),
--                                                               ' +-.0123456789',
--                                                               ' '))) IS NULL THEN
--                                    SUBSTR(GE2B3D.D_9_1, 1, 8)
--                            END
                                case
                                    when upper(ge2b3d.d_9_1) in ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                  'NASK', 'NINF', 'PINF' ) then
                                        ge2b3d.d_9_1
                                    when regexp_like ( ge2b3d.d_9_1,
                                                       '^[[:digit:]]+$' ) then
                                            case
                                                when length(ge2b3d.d_9_1) = 8  then
                                                    to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(ge2b3d.d_9_1) = 14 then
                                                    to_char(to_date(ge2b3d.d_9_1, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                when length(ge2b3d.d_9_1) = 6  then
                                                    to_char(to_date(ge2b3d.d_9_1, 'YYYYMM'), 'MON-YYYY')
                                                when length(ge2b3d.d_9_1) = 4  then
                                                    to_char(to_date(ge2b3d.d_9_1, 'YYYY'), 'YYYY')
                                            end
                                    else
                                        null
                                end                                                            as patient_death_date,
--                                decode((
--                                    SELECT
--                                        lv_charval2
--                                    FROM
--                                        halo.gom_lv lk
--                                    WHERE
--                                            lk.lv_refid = 502
--                                        AND lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
--                                ),
--                                       NULL,
--                                       'NO',
--                                       'YES')                                                 
                                (
                                    select
                                        lv_charval2
                                    from
                                        halo.gom_lv lk
                                    where
                                        lk.lv_refid in ( 502, 501 )
                                        and lower(lk.lv_charval1) = lower(ge2b3d.d_9_3)
                                )                                                              as patient_autopsy_done,
   -----
                                (
                                    select
                                        listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gec92r.id
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_d_9_2_r     gec92r
                                    where
                                            gec92r.master_id = gpm.master_id
                                        and gec92r.revision = gpm.revision
                                        and mllt.llt_code = gec92r.d_9_2_r_1b
                                        and mllt.meddra_version = gec92r.d_9_2_r_1a
                                        and mllt.language_code = 'EN'
                                    group by
                                        gec92r.master_id,
                                        gec92r.revision
                                )                                                              as patient_cause_death_reported_meddra_code_llt
                                ,
                                (
                                    select
                                        listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gec94r.id
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_d_9_4_r     gec94r
                                    where
                                            gec94r.master_id = gpm.master_id
                                        and gec94r.revision = gpm.revision
                                        and mllt.llt_code = gec94r.d_9_4_r_1b
                                        and mllt.meddra_version = gec94r.d_9_4_r_1a
                                        and mllt.language_code = 'EN'
                                    group by
                                        gec94r.master_id,
                                        gec94r.revision
                                )                                                              as patient_cause_death_autopsy_meddra_code_llt
                                ,
--    to_char(substr(ge2b3d.d_7_2, 1, 4000))
                                ge2b3d.d_7_2                                                   as patient_medical_history_text,
                                (
                                    select
                                        listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            ged71r_i.id
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_d_7_1_r     ged71r_i
                                    where
                                            ged71r_i.master_id = gpm.master_id
                                        and ged71r_i.revision = gpm.revision
                                        and mllt.llt_code = ged71r_i.d_7_1_r_1b
                                        and mllt.meddra_version = ged71r_i.d_7_1_r_1a
                                        and mllt.language_code = 'EN'
                                    group by
                                        ged71r_i.master_id,
                                        ged71r_i.revision
                                )                                                              as patient_medical_history_meddra_code_llt
                                ,
                                (
                                    select
                                        listagg(ged81r.d_8_r_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            ged81r.id
                                        )
                                    from
                                        halo.gom_e2br3_d_8_r ged81r
                                    where
                                            ged81r.master_id = gpm.master_id
                                        and ged81r.revision = gpm.revision
                                    group by
                                        ged81r.master_id,
                                        ged81r.revision
                                )                                                              as patient_product_name_verbatim,
                                (
                                    select
                                        gegk_i.g_k_2_2
                                    from
                                        halo.gom_e2br3_g_k gegk_i
                                    where
                                            gegk_i.master_id = gpm.master_id
                                        and gegk_i.revision = gpm.revision
                                        and gegk_i.g_k_1 = 1
                                        and gegk_i.sort_order = 1
                                )                                                              as product_name_verbatim_primary_suspect
                                ,
                                (
                                    select
                                        drug_name_override
                                    from
                                        halo.gom_e2br3_g_k gegk_i
                                    where
                                            gegk_i.master_id = gpm.master_id
                                        and gegk_i.revision = gpm.revision
                                        and gegk_i.g_k_1 = 1
                                        and sort_order = 1
                                )                                                              as incident_drug_coded_title_d,
   --
                                (
                                    select
                                        listagg(gecgk23r.g_k_2_3_r_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gecgk23r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_2_3_r gecgk23r
                                    where
                                            gecgk23r.master_id = gpm.master_id
                                        and gecgk23r.revision = gpm.revision
                                        and ge23gk.id = gecgk23r.product_id
                                    group by
                                        gecgk23r.master_id,
                                        gecgk23r.revision
                                )                                                              as product_substance_name_primary_suspect
                                ,
    ---
                                (
                                    select
                                        listagg(
                                            case
                                                when gecgk23r.g_k_2_3_r_3a is not null
                                                     or gecgk23r.g_k_2_3_r_3b is not null then
                                                    gecgk23r.g_k_2_3_r_3a
                                                    || ' '
                                                    || gecgk23r.g_k_2_3_r_3b
                                                else
                                                    null
                                            end, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gecgk23r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_2_3_r gecgk23r
                                    where
                                            gecgk23r.master_id = gpm.master_id
                                        and gecgk23r.revision = gpm.revision
                                        and ge23gk.id = gecgk23r.product_id
                                    group by
                                        gecgk23r.master_id,
                                        gecgk23r.revision
                                )                                                              as product_substance_strength_primary_suspect
                                , --changed
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_lv lk
                                    where
                                            lk.lv_numval1 = ge23gk.product_type
                                        and lk.lv_refid = 610
                                )                                                              as product_type,
                                decode(
                                    upper(ge23gk.g_k_2_5),
                                    'FALSE',
                                    'NO',
                                    'TRUE',
                                    'YES'
                                )                                                              as product_blinded_primary_suspect,
                                ge23gk.g_k_3_1                                                 as product_authorisation_number,
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_lv lk
                                    where
                                            ge23gk.g_k_3_2 = lk.lv_charval2
                                        and lk.lv_refid = 1
                                )                                                              as product_authorisation_country,
                                ge23gk.g_k_3_3                                                 as product_authorisation_holder,
--
                                (
                                    select
                                        listagg(pharm_form_name, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            mspr.mpd_st_pharm_form_id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r,
                                        halo.mpd_st_pharm_form mspr
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                        and gegk4r.g_k_4_r_9_1_codelist = mspr.mpd_st_pharm_form_id
                                )                                                              as product_form_code_primary_suspect,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_9_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_form_text_primary_suspect,
		 --
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_dose_form_termid_primary_suspect
                                ,
                                (
                                    select
                                        listagg(msar.admin_route_name, '; ' on overflow truncate '...' without count) within group(
                                        order by
               -- GEGK4R.ID
                                            msar.mpd_st_admin_route_id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r  gegk4r,
                                        halo.mpd_st_admin_route msar
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                        and gegk4r.g_k_4_r_10_1_codelist = msar.mpd_st_admin_route_id
                                )                                                              as product_route_code_primary_suspect,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_route_text_primary_suspect,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_1a
                                                || ' '
                                                || gegk4r.g_k_4_r_1b, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_dosage_product_dosage_unit_primary_suspect
                                ,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_2
                                                || ' '
                                                ||(
                                            select
                                                lv_charval2
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 516
                                                and lv_charval1 = gegk4r.g_k_4_r_3
                                        ), '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_dose_interval_primary_suspect
                                ,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_7, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_batch_number_primary_suspect
                                ,
                                (
                                    select
                                        listagg(
                                    --GEGK4R.G_K_4_R_4
                                            case
                                                when upper(gegk4r.g_k_4_r_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                'NASK', 'NINF', 'PINF') then
                                                    gegk4r.g_k_4_r_4
                                                when regexp_like(gegk4r.g_k_4_r_4,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(gegk4r.g_k_4_r_4) = 8  then
                                                                to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(gegk4r.g_k_4_r_4) = 14 then
                                                                to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gegk4r.g_k_4_r_4) = 6  then
                                                                to_char(to_date(gegk4r.g_k_4_r_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gegk4r.g_k_4_r_4) = 4  then
                                                                to_char(to_date(gegk4r.g_k_4_r_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end
                                            || ' - '
                                            ||
                                            --GEGK4R.G_K_4_R_5
                                            case
                                                when upper(gegk4r.g_k_4_r_5) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                                'NASK', 'NINF', 'PINF') then
                                                    gegk4r.g_k_4_r_5
                                                when regexp_like(gegk4r.g_k_4_r_5,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(gegk4r.g_k_4_r_5) = 8  then
                                                                to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(gegk4r.g_k_4_r_5) = 14 then
                                                                to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gegk4r.g_k_4_r_5) = 6  then
                                                                to_char(to_date(gegk4r.g_k_4_r_5, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gegk4r.g_k_4_r_5) = 4  then
                                                                to_char(to_date(gegk4r.g_k_4_r_5, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end,
                                            '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                )                                                              as product_start_date_product_last_date_primary_suspect
                                ,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_6a
                                                || ' '
                                                || lk.lv_charval2, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r,
                                        halo.gom_lv            lk
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                        and lk.lv_charval1 = gegk4r.g_k_4_r_6b
                                        and lk.lv_refid = 508
                                )                                                              as product_administration_duration_primary_suspect
                                ,
                                (
                                    select
                                        listagg(gegk4r.g_k_4_r_8, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk4r.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_4_r gegk4r,
                                        halo.gom_lv            lk
                                    where
                                            gegk4r.master_id = gpm.master_id
                                        and gegk4r.revision = gpm.revision
                                        and gegk4r.product_id = ge23gk.id
                                        and lk.lv_charval1 = gegk4r.g_k_4_r_6b
                                        and lk.lv_refid = 508
                                )                                                              as product_dosage_text_primary_suspect
                                ,
    --
                                ge23gk.g_k_5a
                                || ' '
                                || ge23gk.g_k_5b                                               as product_dose_to_event,
    --
                                (
                                    select
                                        lk.lv_charval1
                                    from
                                        halo.gom_lv lk
                                    where
                                            lk.lv_refid = 515
                                        and lk.lv_numval1 = ge23gk.g_k_8
                                )                                                              as product_action_taken,
                                (
                                    select
                                        listagg(lk.lv_charval2, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk1r_i.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_10_r gegk1r_i,
                                        halo.gom_lv             lk
                                    where
                                            gegk1r_i.master_id = gpm.master_id
                                        and gegk1r_i.revision = gpm.revision
                                        and gegk1r_i.product_id = ge23gk.id
                                        and lk.lv_charval1 = gegk1r_i.g_k_10_r
                                        and lk.lv_refid = 606
                                )                                                              as product_additional_info_coded,
                                (
                                    select
                                        listagg(gegk7r_i.g_k_7_r_1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk7r_i.id
                                        )
                                    from
                                        halo.gom_e2br3_g_k_7_r gegk7r_i
                                    where
                                            gegk7r_i.master_id = gpm.master_id
                                        and gegk7r_i.revision = gpm.revision
                                        and gegk7r_i.product_id = ge23gk.id
                                )                                                              as product_indication_verbatim,
                                (
                                    select
                                        listagg(mllt.llt_name
                                                || ' ('
                                                || to_char(mllt.llt_code)
                                                || ')',
                                                '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk7r_i.id
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_g_k_7_r     gegk7r_i
                                    where
                                            gegk7r_i.master_id = gpm.master_id
                                        and gegk7r_i.revision = gpm.revision
                                        and mllt.llt_code = gegk7r_i.g_k_7_r_2b
                                        and mllt.meddra_version = gegk7r_i.g_k_7_r_2a
                                        and mllt.language_code = 'EN'
                                    group by
                                        gegk7r_i.master_id,
                                        gegk7r_i.revision
                                )                                                              as product_indication_meddra_code_llt,
                                (
                                    select
                                        listagg(gegk_i.g_k_2_2, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gegk_i.sort_order
                                        )
                                    from
                                        halo.gom_e2br3_g_k gegk_i
                                    where
                                            gegk_i.master_id = gpm.master_id
                                        and gegk_i.revision = gpm.revision
                                        and gegk_i.sort_order != 1
                                        and gegk_i.g_k_1 = 1
                                    group by
                                        gegk_i.master_id,
                                        gegk_i.revision
                                )                                                              as product_name_verbatim_other_suspect
                                ,
                                (
                                    select
                                        listagg(gegk_i.drug_name_override, '; ' on overflow truncate '...' without count) within group
                                        (
                                        order by
                                            gegk_i.sort_order
                                        )
                                    from
                                        halo.gom_e2br3_g_k gegk_i
                                    where
                                            gegk_i.master_id = gpm.master_id
                                        and gegk_i.revision = gpm.revision
                                        and gegk_i.sort_order != 1
                                        and gegk_i.g_k_1 = 1
                                    group by
                                        gegk_i.master_id,
                                        gegk_i.revision
                                )                                                              as incident_drug_coded_title_other_suspect_d
                                ,
                                (
                                    select
                                        listagg(gee_i.e_i_1_2, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.gom_e2br3_e gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_as_reported,
                                (
                                    select
                                        listagg(mst.soc_name
--                    || ' ('
--                    || to_char(mst.soc_code)
--                    || ')'
                                        , '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_soc_term mst,
                                        halo.gom_e2br3_e     gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mst.soc_code = gee_i.e_i_2_1b_soc_code
                                        and mst.meddra_version = gee_i.e_i_2_1a
                                        and mst.language_code = 'EN'
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_meddra_soc,
                                (
                                    select
                                        listagg(mpt.pt_name
--                    || ' ('
--                    || to_char(mpt.pt_code)
--                    || ')'
                                        , '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_pref_term mpt,
                                        halo.gom_e2br3_e      gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mpt.pt_code = gee_i.e_i_2_1b_pt_code
                                        and mpt.meddra_version = gee_i.e_i_2_1a
                                        and mpt.language_code = 'EN'
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_meddra_pt,
                                (
                                    select
                                        listagg(mllt.llt_name
--                    || ' ('
--                    || to_char(mllt.llt_code)
--                    || ')'
                                        , '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_e           gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mllt.llt_code = gee_i.e_i_2_1b
                                        and mllt.meddra_version = gee_i.e_i_2_1a
                                        and mllt.language_code = 'EN'
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_meddra_llt,
                                (
                                    select
                                        listagg(mllt.llt_name
--                    || ' ('
--                    || to_char(mllt.llt_code)
--                    || ')'
                                        , '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_e           gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mllt.llt_code = gee_i.e_i_2_1b
                                        and mllt.meddra_version = gee_i.e_i_2_1a
                                        and mllt.language_code = 'EN'
                                        and ( upper(e_i_3_2a) = 'TRUE'
                                              or upper(e_i_3_2b) = 'TRUE' )
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as f_lt_event_llt,
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when upper(gec_iv.e_i_3_2a) = 'TRUE' then
                                                        2
                                                    when upper(gec_iv.e_i_3_2b) = 'TRUE' then
                                                        2
                                                    when upper(gec_iv.e_i_3_2c) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2d) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2e) = 'TRUE' then
                                                        1
                                                    when upper(gec_iv.e_i_3_2f) = 'TRUE' then
                                                        1
                                                    else
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_e gec_iv
                                        where
                                                gec_iv.master_id = gpm.master_id
                                            and gec_iv.revision = gpm.revision
                                        group by
                                            gec_iv.master_id,
                                            gec_iv.revision
                                    ),
                                        0),
                                    2,
                                    'SERIOUS (FLT)',
                                    1,
                                    'SERIOUS (NON FLT)',
                                    'NON SERIOUS'
                                )                                                              as non_f_lt,
                                (
                                    select
                                        listagg(mllt.llt_name
                                                || ':'
                                                ||
                                                case
                                                    when upper(e_i_3_2a) = 'TRUE'
                                                         or upper(e_i_3_2b) = 'TRUE'
                                                         or upper(e_i_3_2c) = 'TRUE'
                                                         or upper(e_i_3_2d) = 'TRUE'
                                                         or upper(e_i_3_2e) = 'TRUE'
                                                         or upper(e_i_3_2f) = 'TRUE' then
                                                        'YES'
                                                    else
                                                        'NO'
                                                end,
                                                '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_e           gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mllt.llt_code = gee_i.e_i_2_1b
                                        and mllt.meddra_version = gee_i.e_i_2_1a
                                        and mllt.language_code = 'EN'
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_seriousness,
                                (
                                    select
                                        listagg(mllt.llt_name
                                                || ':'
                                                || gl.lv_charval1, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.meddra_low_level_term mllt,
                                        halo.gom_e2br3_e           gee_i,
                                        halo.gom_lv                gl
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and mllt.llt_code = gee_i.e_i_2_1b
                                        and mllt.meddra_version = gee_i.e_i_2_1a
                                        and gl.lv_numval1 = gee_i.e_i_7
                                        and mllt.language_code = 'EN'
                                        and gl.lv_refid = 519
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_outcome,
                                (
                                    select
                                        min(
--                                        CASE
--                                            WHEN LENGTH(SUBSTR(GEE_I.E_I_4, 1, 8)) = 8
--                                                 AND LENGTH(TRIM(TRANSLATE(SUBSTR(GEE_I.E_I_4, 1, 8),
--                                                                           ' +-.0123456789',
--                                                                           ' '))) IS NULL THEN
--                                                SUBSTR(GEE_I.E_I_4, 1, 8)
--                                        END

                                            case
                                                when regexp_like(gee_i.e_i_4,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(gee_i.e_i_4) = 8  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(gee_i.e_i_4) = 14 then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gee_i.e_i_4) = 6  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gee_i.e_i_4) = 4  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end
                                        )
                                    from
                                        halo.gom_e2br3_e gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as earliest_event_onset_date,
                                (
                                    select
--        CASE
--                WHEN upper(gee_i.e_i_4) IN ( 'NI', 'MSK', 'UNK', 'NA', 'ASKU',
--                               'NASK', 'NINF', 'PINF' ) THEN
--        gee_i.e_i_4
--        else
                                        max(
                                            case
--                                        CASE
--                                            WHEN LENGTH(SUBSTR(GEE_I.E_I_4, 1, 8)) = 8
--                                                 AND LENGTH(TRIM(TRANSLATE(SUBSTR(GEE_I.E_I_4, 1, 8),
--                                                                           ' +-.0123456789',
--                                                                           ' '))) IS NULL THEN
--                                                SUBSTR(GEE_I.E_I_4, 1, 8)
--                                        END

                                                when regexp_like(gee_i.e_i_4,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(gee_i.e_i_4) = 8  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(gee_i.e_i_4) = 14 then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(gee_i.e_i_4) = 6  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(gee_i.e_i_4) = 4  then
                                                                to_char(to_date(gee_i.e_i_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end
                                        )
--end
                                    from
                                        halo.gom_e2br3_e gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                        and gee_i.e_i_7 in ( 5, 4, 1 )
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as latest_event_onset_date,
                                (
                                    select
                                        listagg(gee_i.e_i_intensity, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            gee_i.sort_order
                                        )
                                    from
                                        halo.gom_e2br3_e gee_i
                                    where
                                            gee_i.master_id = gpm.master_id
                                        and gee_i.revision = gpm.revision
                                    group by
                                        gee_i.master_id,
                                        gee_i.revision
                                )                                                              as event_intensity,
                                geh.h_1                                                        as case_narrative,
                                geh.h_4                                                        as sender_comment,

    --
                                (
                                    select
                                        listagg(gpmxk.keyword, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            id
                                        )
                                    from
                                        halo.gom_process_master_x_keywords gpmxk
                                    where
                                            upper(gpmxk.context) = 'TAG'
                                        and gpm.master_id = gpmxk.master_id
                                        and upper(gpmxk.context) = 'TAG'
                                    group by
                                        gpmxk.master_id
                                )                                                              as keyword,

    --
                                (
                                    select
                                        listagg(gec191.c_1_9_1_r_1
                                                || ': '
                                                || gec191.c_1_9_1_r_2, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            id
                                        )
                                    from
                                        halo.gom_e2br3_c_1_9_1_r gec191
                                    where
                                            gpm.master_id = gec191.master_id
                                        and gpm.revision = gec191.revision
                                    group by
                                        gec191.master_id,
                                        gec191.revision
                                )                                                              as sender_case_id,
    --
                                (
                                    select
                                        listagg(gec11.c_1_10_r, '; ' on overflow truncate '...' without count) within group(
                                        order by
                                            id
                                        )
                                    from
                                        halo.gom_e2br3_c_1_10_r gec11
                                    where
                                            gpm.master_id = gec11.master_id
                                        and gpm.revision = gec11.revision
                                    group by
                                        gec11.master_id,
                                        gec11.revision
                                )                                                              as case_linked_report,
                                to_char(gpm.last_modified_date, 'DD-MON-YYYY hh24:MI:SS')      as last_modify_dt, --updated
                                gpm.master_wf_id                                               as wf_id,
                                gpm.entity_id                                                  as entity_id
                            from
                                halo.gom_process_master   gpm
                                left join halo.gom_wf_task_instance gwti on gpm.master_id = gwti.wf_task_processrecordid
                                                                            and gpm.master_wf_id = gwti.wf_id
                                                                            and gpm.revision = gwti.process_record_revision
                                                                            and gwti.wf_task_instance_id in (
                                    select
                                        max(gwti2.wf_task_instance_id) wf_task_instance_id
                                    from
                                        halo.gom_wf_task_instance gwti2
                                    group by
                                        gwti2.wf_task_processrecordid, gwti2.process_record_revision
                                )
                                left join halo.gom_e2br3_c          gec on gpm.master_id = gec.master_id
                                                                  and gpm.revision = gec.revision
                                                                  and gpm.entity_id = gec.entity_id
                                left join halo.gom_e2br3_g_k        ge23gk on gpm.master_id = ge23gk.master_id
                                                                       and gpm.entity_id = ge23gk.entity_id
                                                                       and gpm.revision = ge23gk.revision
                                                                       and ge23gk.g_k_1 = 1
                                                                       and ge23gk.sort_order = 1
                                left join (
                                    select
                                        id,
                                        master_id,
                                        revision,
                                        seq_num,
                                        h_1,
                                        h_1_comprehend,
                                        h_2,
                                        h_4,
                                        case
                                            when (
                                                select
                                                    count(1)
                                                from
                                                    halo.gom_e2br3_e
                                                where
                                                    ( e_i_3_2a = 'true'
                                                      or e_i_3_2b = 'true'
                                                      or e_i_3_2c = 'true'
                                                      or e_i_3_2d = 'true'
                                                      or e_i_3_2f = 'true' )
                                                    and gom_e2br3_e.master_id = gom_e2br3_h.master_id
                                                    and gom_e2br3_e.revision = gom_e2br3_h.revision
                                            ) > 0 then
                                                'Serious'
                                            else
                                                'Non-serious'
                                        end as case_ser_calculated,
                                        additional_notes,
                                        entity_id
                                    from
                                        halo.gom_e2br3_h
                                )                         geh on gpm.master_id = geh.master_id
                                         and gpm.revision = geh.revision
                                         and gpm.entity_id = geh.entity_id
                                left join halo.gom_e2br3_d          ge2b3d on gpm.master_id = ge2b3d.master_id
                                                                     and gpm.revision = ge2b3d.revision
                                                                     and gpm.entity_id = ge2b3d.entity_id
                            where
                                    gpm.master_coreprocess = 1
                                and gpm.master_id = v_master_list(indx).master_id
                                and gpm.revision = v_master_list(indx).revision
                                and gpm.entity_id = enty_data.entity_id
--                            AND enty_data.entity_id = V_MASTER_LIST(INDX).ENTITY_ID
                        ) src on ( src.incident_master_id = tgt.incident_master_id
                                   and src.record_revision = tgt.record_revision
                                   and src.entity_id = tgt.entity_id )
                        when matched then update
                        set tgt.master_orgentity_id = src.master_orgentity_id,
                            tgt.case_intake_id = src.case_intake_id,
                            tgt.workflow = src.workflow,
                            tgt.revision_complete = src.revision_complete,
                            tgt.latest_completed_revision = src.latest_completed_revision,
                            tgt.latest_revision = src.latest_revision,
                            tgt.current_workflow_state = src.current_workflow_state,
                            tgt.assigned_group = src.assigned_group,
                            tgt.assigned_user = src.assigned_user,
                            tgt.incident_wf_task_due_date = src.incident_wf_task_due_date,
                            tgt.incident_last_modified_date = src.incident_last_modified_date,
                            tgt.record_revision_deactivated = src.record_revision_deactivated,
                            tgt.incident_sender_nullification = src.incident_sender_nullification,
                            tgt.incident_sender_nullification_reason = src.incident_sender_nullification_reason,
                            tgt.incident_priority = src.incident_priority,
                            tgt.sender_unique_case_id = src.sender_unique_case_id,
                            tgt.case_nonvalid = src.case_nonvalid,
                            tgt.company_number = src.company_number,
                            tgt.sender_wwucid = src.sender_wwucid,
                            tgt.case_type = src.case_type,
                            tgt.report_type = src.report_type,
                            tgt.incident_latest_receipt_date = src.incident_latest_receipt_date,
                            tgt.incident_initial_receipt_date = src.incident_initial_receipt_date,
                            tgt.record_createtime = src.record_createtime,
                            tgt.created_by_user = src.created_by_user,
                            tgt.last_task_completed_user = src.last_task_completed_user,
                            tgt.affiliate_latest_receipt_date = src.affiliate_latest_receipt_date,
                            tgt.incident_expedited_report = src.incident_expedited_report,
                            tgt.study_type = src.study_type,
                            tgt.study_number = src.study_number,
                            tgt.study_registration_number = src.study_registration_number,
                            tgt.study_arm = src.study_arm,
                            tgt.case_ser_calculated = src.case_ser_calculated,
                            tgt.event_fatal_or_lt = src.event_fatal_or_lt,
                            tgt.incident_event_seriousness = src.incident_event_seriousness,
                            tgt.case_listedness = src.case_listedness,
                            tgt.case_causality = src.case_causality,
                            tgt.hcp_confirmed_event = src.hcp_confirmed_event,
                            tgt.event_country = src.event_country,
                            tgt.reporter_country_primary = src.reporter_country_primary,
                            tgt.reporter_qualification_primary = src.reporter_qualification_primary,
                            tgt.reporter_hcp_reported_primary = src.reporter_hcp_reported_primary,
                            tgt.patient_age = src.patient_age,
                            tgt.patient_age_unit = src.patient_age_unit,
                            tgt.patient_gender = src.patient_gender,
                            tgt.patient_investigation_number = src.patient_investigation_number,
                            tgt.patient_dob = src.patient_dob,
                            tgt.patient_age_group = src.patient_age_group,
                            tgt.pregnant = src.pregnant,
                            tgt.patient_death_date = src.patient_death_date,
                            tgt.patient_autopsy_done = src.patient_autopsy_done,
                            tgt.patient_cause_death_reported_meddra_code_llt = src.patient_cause_death_reported_meddra_code_llt,
                            tgt.patient_cause_death_autopsy_meddra_code_llt = src.patient_cause_death_autopsy_meddra_code_llt,
                            tgt.patient_medical_history_text = src.patient_medical_history_text,
                            tgt.patient_medical_history_meddra_code_llt = src.patient_medical_history_meddra_code_llt,
                            tgt.patient_product_name_verbatim = src.patient_product_name_verbatim,
                            tgt.product_name_verbatim_primary_suspect = src.product_name_verbatim_primary_suspect,
                            tgt.incident_drug_coded_title_d = src.incident_drug_coded_title_d,
                            tgt.product_substance_name_primary_suspect = src.product_substance_name_primary_suspect,
                            tgt.product_substance_strength_primary_suspect = src.product_substance_strength_primary_suspect,
                            tgt.product_type = src.product_type,
                            tgt.product_blinded_primary_suspect = src.product_blinded_primary_suspect,
                            tgt.product_authorisation_number = src.product_authorisation_number,
                            tgt.product_authorisation_country = src.product_authorisation_country,
                            tgt.product_authorisation_holder = src.product_authorisation_holder,
                            tgt.product_form_code_primary_suspect = src.product_form_code_primary_suspect,
                            tgt.product_form_text_primary_suspect = src.product_form_text_primary_suspect,
                            tgt.product_dose_form_termid_primary_suspect = src.product_dose_form_termid_primary_suspect,
                            tgt.product_route_code_primary_suspect = src.product_route_code_primary_suspect,
                            tgt.product_route_text_primary_suspect = src.product_route_text_primary_suspect,
                            tgt.product_dosage_product_dosage_unit_primary_suspect = src.product_dosage_product_dosage_unit_primary_suspect
                            ,
                            tgt.product_dose_interval_primary_suspect = src.product_dose_interval_primary_suspect,
                            tgt.product_batch_number_primary_suspect = src.product_batch_number_primary_suspect,
                            tgt.product_start_date_product_last_date_primary_suspect = src.product_start_date_product_last_date_primary_suspect
                            ,
                            tgt.product_administration_duration_primary_suspect = src.product_administration_duration_primary_suspect
                            ,
                            tgt.product_dosage_text_primary_suspect = src.product_dosage_text_primary_suspect,
                            tgt.product_dose_to_event = src.product_dose_to_event,
                            tgt.product_action_taken = src.product_action_taken,
                            tgt.product_additional_info_coded = src.product_additional_info_coded,
                            tgt.product_indication_verbatim = src.product_indication_verbatim,
                            tgt.product_indication_meddra_code_llt = src.product_indication_meddra_code_llt,
                            tgt.product_name_verbatim_other_suspect = src.product_name_verbatim_other_suspect,
                            tgt.incident_drug_coded_title_other_suspect_d = src.incident_drug_coded_title_other_suspect_d,
                            tgt.event_as_reported = src.event_as_reported,
                            tgt.event_meddra_soc = src.event_meddra_soc,
                            tgt.event_meddra_pt = src.event_meddra_pt,
                            tgt.event_meddra_llt = src.event_meddra_llt,
                            tgt.f_lt_event_llt = src.f_lt_event_llt,
                            tgt.non_f_lt = src.non_f_lt,
                            tgt.event_seriousness = src.event_seriousness,
                            tgt.event_outcome = src.event_outcome,
                            tgt.earliest_event_onset_date = src.earliest_event_onset_date,
                            tgt.latest_event_onset_date = src.latest_event_onset_date,
                            tgt.event_intensity = src.event_intensity,
                            tgt.case_narrative = src.case_narrative,
                            tgt.sender_comment = src.sender_comment,
                            tgt.keyword = src.keyword,
                            tgt.sender_case_id = src.sender_case_id,
                            tgt.case_linked_report = src.case_linked_report,
                            tgt.last_modify_dt = src.last_modify_dt,
                            tgt.wf_id = src.wf_id
                        when not matched then
                        insert (
                            tgt.incident_master_id,
                            tgt.master_orgentity_id,
                            tgt.case_intake_id,
                            tgt.record_revision,
                            tgt.workflow,
                            tgt.revision_complete,
                            tgt.latest_completed_revision,
                            tgt.latest_revision,
                            tgt.current_workflow_state,
                            tgt.assigned_group,
                            tgt.assigned_user,
                            tgt.incident_wf_task_due_date,
                            tgt.incident_last_modified_date,
                            tgt.record_revision_deactivated,
                            tgt.incident_sender_nullification,
                            tgt.incident_sender_nullification_reason,
                            tgt.incident_priority,
                            tgt.sender_unique_case_id,
                            tgt.case_nonvalid,
                            tgt.company_number,
                            tgt.sender_wwucid,
                            tgt.case_type,
                            tgt.report_type,
                            tgt.incident_latest_receipt_date,
                            tgt.incident_initial_receipt_date,
                            tgt.record_createtime,
                            tgt.created_by_user,
                            tgt.last_task_completed_user,
                            tgt.affiliate_latest_receipt_date,
                            tgt.incident_expedited_report,
                            tgt.study_type,
                            tgt.study_number,
                            tgt.study_registration_number,
                            tgt.study_arm,
                            tgt.case_ser_calculated,
                            tgt.event_fatal_or_lt,
                            tgt.incident_event_seriousness,
                            tgt.case_listedness,
                            tgt.case_causality,
                            tgt.hcp_confirmed_event,
                            tgt.event_country,
                            tgt.reporter_country_primary,
                            tgt.reporter_qualification_primary,
                            tgt.reporter_hcp_reported_primary,
                            tgt.patient_age,
                            tgt.patient_age_unit,
                            tgt.patient_gender,
                            tgt.patient_investigation_number,
                            tgt.patient_dob,
                            tgt.patient_age_group,
                            tgt.pregnant,
                            tgt.patient_death_date,
                            tgt.patient_autopsy_done,
                            tgt.patient_cause_death_reported_meddra_code_llt,
                            tgt.patient_cause_death_autopsy_meddra_code_llt,
                            tgt.patient_medical_history_text,
                            tgt.patient_medical_history_meddra_code_llt,
                            tgt.patient_product_name_verbatim,
                            tgt.product_name_verbatim_primary_suspect,
                            tgt.incident_drug_coded_title_d,
                            tgt.product_substance_name_primary_suspect,
                            tgt.product_substance_strength_primary_suspect,
                            tgt.product_type,
                            tgt.product_blinded_primary_suspect,
                            tgt.product_authorisation_number,
                            tgt.product_authorisation_country,
                            tgt.product_authorisation_holder,
                            tgt.product_form_code_primary_suspect,
                            tgt.product_form_text_primary_suspect,
                            tgt.product_dose_form_termid_primary_suspect,
                            tgt.product_route_code_primary_suspect,
                            tgt.product_route_text_primary_suspect,
                            tgt.product_dosage_product_dosage_unit_primary_suspect,
                            tgt.product_dose_interval_primary_suspect,
                            tgt.product_batch_number_primary_suspect,
                            tgt.product_start_date_product_last_date_primary_suspect,
                            tgt.product_administration_duration_primary_suspect,
                            tgt.product_dosage_text_primary_suspect,
                            tgt.product_dose_to_event,
                            tgt.product_action_taken,
                            tgt.product_additional_info_coded,
                            tgt.product_indication_verbatim,
                            tgt.product_indication_meddra_code_llt,
                            tgt.product_name_verbatim_other_suspect,
                            tgt.incident_drug_coded_title_other_suspect_d,
                            tgt.event_as_reported,
                            tgt.event_meddra_soc,
                            tgt.event_meddra_pt,
                            tgt.event_meddra_llt,
                            tgt.f_lt_event_llt,
                            tgt.non_f_lt,
                            tgt.event_seriousness,
                            tgt.event_outcome,
                            tgt.earliest_event_onset_date,
                            tgt.latest_event_onset_date,
                            tgt.event_intensity,
                            tgt.case_narrative,
                            tgt.sender_comment,
                            tgt.keyword,
                            tgt.sender_case_id,
                            tgt.case_linked_report,
                            tgt.last_modify_dt,
                            tgt.wf_id,
                            tgt.entity_id )
                        values
                            ( src.incident_master_id,
                              src.master_orgentity_id,
                              src.case_intake_id,
                              src.record_revision,
                              src.workflow,
                              src.revision_complete,
                              src.latest_completed_revision,
                              src.latest_revision,
                              src.current_workflow_state,
                              src.assigned_group,
                              src.assigned_user,
                              src.incident_wf_task_due_date,
                              src.incident_last_modified_date,
                              src.record_revision_deactivated,
                              src.incident_sender_nullification,
                              src.incident_sender_nullification_reason,
                              src.incident_priority,
                              src.sender_unique_case_id,
                              src.case_nonvalid,
                              src.company_number,
                              src.sender_wwucid,
                              src.case_type,
                              src.report_type,
                              src.incident_latest_receipt_date,
                              src.incident_initial_receipt_date,
                              src.record_createtime,
                              src.created_by_user,
                              src.last_task_completed_user,
                              src.affiliate_latest_receipt_date,
                              src.incident_expedited_report,
                              src.study_type,
                              src.study_number,
                              src.study_registration_number,
                              src.study_arm,
                              src.case_ser_calculated,
                              src.event_fatal_or_lt,
                              src.incident_event_seriousness,
                              src.case_listedness,
                              src.case_causality,
                              src.hcp_confirmed_event,
                              src.event_country,
                              src.reporter_country_primary,
                              src.reporter_qualification_primary,
                              src.reporter_hcp_reported_primary,
                              src.patient_age,
                              src.patient_age_unit,
                              src.patient_gender,
                              src.patient_investigation_number,
                              src.patient_dob,
                              src.patient_age_group,
                              src.pregnant,
                              src.patient_death_date,
                              src.patient_autopsy_done,
                              src.patient_cause_death_reported_meddra_code_llt,
                              src.patient_cause_death_autopsy_meddra_code_llt,
                              src.patient_medical_history_text,
                              src.patient_medical_history_meddra_code_llt,
                              src.patient_product_name_verbatim,
                              src.product_name_verbatim_primary_suspect,
                              src.incident_drug_coded_title_d,
                              src.product_substance_name_primary_suspect,
                              src.product_substance_strength_primary_suspect,
                              src.product_type,
                              src.product_blinded_primary_suspect,
                              src.product_authorisation_number,
                              src.product_authorisation_country,
                              src.product_authorisation_holder,
                              src.product_form_code_primary_suspect,
                              src.product_form_text_primary_suspect,
                              src.product_dose_form_termid_primary_suspect,
                              src.product_route_code_primary_suspect,
                              src.product_route_text_primary_suspect,
                              src.product_dosage_product_dosage_unit_primary_suspect,
                              src.product_dose_interval_primary_suspect,
                              src.product_batch_number_primary_suspect,
                              src.product_start_date_product_last_date_primary_suspect,
                              src.product_administration_duration_primary_suspect,
                              src.product_dosage_text_primary_suspect,
                              src.product_dose_to_event,
                              src.product_action_taken,
                              src.product_additional_info_coded,
                              src.product_indication_verbatim,
                              src.product_indication_meddra_code_llt,
                              src.product_name_verbatim_other_suspect,
                              src.incident_drug_coded_title_other_suspect_d,
                              src.event_as_reported,
                              src.event_meddra_soc,
                              src.event_meddra_pt,
                              src.event_meddra_llt,
                              src.f_lt_event_llt,
                              src.non_f_lt,
                              src.event_seriousness,
                              src.event_outcome,
                              src.earliest_event_onset_date,
                              src.latest_event_onset_date,
                              src.event_intensity,
                              src.case_narrative,
                              src.sender_comment,
                              src.keyword,
                              src.sender_case_id,
                              src.case_linked_report,
                              src.last_modify_dt,
                              src.wf_id,
                              src.entity_id );

         /***********IMPORT DATA END LOG***********/
                exception
                    when others then
                        for e_indx in 1..sql%bulk_exceptions.count loop
                            e_errno := sql%bulk_exceptions(e_indx).error_code;
                            e_msg := sqlerrm(-e_errno);
                            e_idx := sql%bulk_exceptions(e_indx).error_index;
                            insert into halo.dimension_import_failure (
                                sr_num,
                                master_id,
                                revision,
                                entity_id,
                                err_code,
                                err_msg,
                                db_object
                            ) values ( seq_mart_import_fail.nextval,
                                       v_master_list(e_idx).master_id,
                                       v_master_list(e_idx).revision,
                                       enty_data.entity_id,
                                       e_errno,
                                       e_msg,
                                       v_db_object );

                        end loop;
                end;

                d_rows_affected := d_rows_affected + sql%rowcount;
                commit;
            end loop;

            close master_id_list;
--        BEGIN
--            UPDATE halo.dimension_configuration
--            SET
--                VALUE = V_CURRENT_RUN
--            WHERE
--                PARAMETER = 'ICSR_REV_PL_LAST_RUN'
--				AND ENTITY_ID = enty_data.ENTITY_ID;
--
--            COMMIT;
--        EXCEPTION
--            WHEN OTHERS THEN
--                ROLLBACK;
--                PKG_MART_REVISION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE,V_DB_OBJECT, enty_data.entity_id);
--
--        END;
    /***********************END OF MERGE************/
            proc_mart_activity_log('Completed run for entity id '
                                   || enty_data.entity_id
                                   || '. ACTIVITY STATUS : END INCREMENTAL SUCCESSFULLY. TOTAL '
                                   || d_rows_affected
                                   || ' ROWS UPDATED. ', enty_data.entity_id);

        end loop;

    exception
        when others then
            proc_mart_error_log('ERROR IN PROCEDURE'
                                || ' '
                                || sqlerrm
                                || ' '
                                || sqlcode
                                || ' '
                                || dbms_utility.format_error_backtrace, v_db_object, null);
    end;

    procedure proc_mart_activity_log (
        acty_desc varchar2,
        entity_id number
    ) is
	    /******************************************************************************
   NAME:       PROC_MART_ACTIVITY_LOG
   PURPOSE:    Created for logging start/stop time for data load
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object varchar2(4000) := 'PKG_MART_REVISION_PER_LINE_IMPORT.PROC_MART_ACTIVITY_LOG';
    begin
        insert into halo.dimension_execution_log (
            activity_id,
            activity_description,
            activity_time,
            activity_entity_id
        ) values ( seq_mart_actvy_log.nextval,
                   acty_desc,
                   current_timestamp,
                   entity_id );

        commit;
    exception
        when others then
            rollback;
            proc_mart_error_log('ERROR WHILE LOGGING DATA IN ACTVY_LOG '
                                || sqlerrm
                                || sqlcode
                                || ' '
                                || dbms_utility.format_error_backtrace, v_db_object, null);

    end;

    procedure proc_mart_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    ) is
	      /******************************************************************************
   NAME:       PROC_MART_ERROR_LOG
   PURPOSE:    Created for logging error during data load
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        pragma autonomous_transaction;
    begin
        insert into halo.dimension_stage_error_log (
            error_id,
            error_description,
            error_time,
            error_object,
            error_entity_id
        ) values ( seq_mart_err_log.nextval,
                   er_desc,
                   current_timestamp,
                   er_obj,
                   entity_id );

        commit;
    exception
        when others then
            raise;
    end;

end pkg_mart_revision_per_line_import_old_v1;
/

