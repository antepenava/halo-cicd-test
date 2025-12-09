-- liquibase formatted sql
-- changeset HALO:1764246404875 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_submission_per_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_submission_per_line_import_old_v1.sql:null:31d0f83b99dc4d142b674969860daef7bcacc635:create

create or replace package body halo.pkg_mart_submission_per_line_import_old_v1 as

    procedure proc_incr_load is
/******************************************************************************
   NAME:       PROC_INCR_LOAD
   PURPOSE:    ETL Procedure for data refresh in Product table ICSR_REVISION_PER_LINE
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object     varchar2(4000) := 'PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_INCR_LOAD';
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
            master_id,
            revision,
            entity_id
        from
            halo.dimension_refresh
        where
            master_coreprocess = 3;
--            AND LAST_MODIFIED_DATE >= V_LAST_RUN;
    begin
        gom_set_session_tz;
        for enty_data in (
            select
                entity_id
            from
                halo.gom_halo_all_entity_ids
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
--                PARAMETER = 'ICSR_SUB_PL_LAST_RUN'
--				AND ENTITY_ID = enty_data.ENTITY_ID;
--        EXCEPTION
--		WHEN NO_DATA_FOUND THEN
--          INSERT INTO halo.dimension_configuration
--                (PARAMETER, VALUE, ENTITY_ID) VALUES ('ICSR_SUB_PL_LAST_RUN', TO_CHAR((CURRENT_TIMESTAMP-INTERVAL '10' YEAR), 'DD-MM-YY HH24:MI:SS'),enty_data.ENTITY_ID)
--                RETURNING CURRENT_TIMESTAMP-INTERVAL '10' YEAR INTO V_LAST_RUN;
--            WHEN OTHERS THEN
--                PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING LAST RUN DATE FROM dimension_configuration TABLE '
--                                                                || ' '
--                                                                || SQLERRM
--                                                                || ' '
--                                                                || SQLCODE
--                                                                || ' '
--                                                                || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE,V_DB_OBJECT, enty_data.entity_id);
--
--                RETURN;
--        END;
--
--    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
--        BEGIN
--            SELECT
--                   -- SYSTIMESTAMP
--				  -- TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
--                  systimestamp
--            INTO V_CURRENT_RUN
--            FROM
--                DUAL;
--
--        EXCEPTION
--            WHEN OTHERS THEN
--                PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE FETCHING CURRENT DATE '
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
                        merge into halo.icsr_submission_per_line tgt
                        using (
                            select
                                master_id,
                                revision,
                                (
                                    select
                                        master_title
                                    from
                                        halo.gom_process_master gpm2
                                    where
                                            gpm2.master_id = (
--                EXISTS(    --taking time
                                                select
                                                    gpm1.master_orgentity_id
                                                from
                                                    halo.gom_process_master gpm1
                                                where
                                                        gpm1.master_id = incident_master_id
                                                    and gpm1.current_revision = 1
                                                    and gpm1.entity_id = entity_id
                                                    and gpm1.master_orgentity_id = gpm2.master_id
                                            )
                                        and gpm2.current_revision = 1
                                        and gpm2.entity_id = entity_id
                                ) as incident_master_orgentity_id,
                                submission_master_orgentity_id,
                                incident_master_id,
                                incident_revision,
                                submission_workflow,
                                entity_id,
                                incident_workflow,
--                                (
--                                    CASE
--                                        WHEN EXISTS (
--                                            SELECT
--                                                1
--                                            FROM
--                                                halo.gom_process_master gpma
--                                            WHERE
--                                                    gpma.master_id = master_id
--                                                AND gpma.master_workflow_complete = 1
--                                                AND gpma.master_deactivated != 1
--                                        ) THEN
--                                            'COMPLETED'
--                                        ELSE
--                                            submission_workflow_state
--                                    END
--                                )
--                                AS 
                                submission_workflow_state,
                                (
                                    case
                                        when exists (
                                            select
                                                1
                                            from
                                                halo.gom_process_master gpma
                                            where
                                                    gpma.master_id = incident_master_id
                                                and gpma.master_workflow_complete = 1
                                                and gpma.master_deactivated != 1
                                        ) then
                                            'COMPLETED'
                                        else
                                            (
                                                select
                                                    gwt.wf_task_name
                                                from
                                                    halo.gom_wf_task_instance gwti,
                                                    halo.gom_wf_tasks         gwt
                                                where
                                                        gwti.wf_task_processrecordid = incident_master_id
                                                    and gwt.wf_task_id = gwti.wf_task_instance_taskid
                                                    and gwt.entity_id = gwti.entity_id
                                                    and gwti.wf_id = (
                                                        select
                                                            icsr.master_wf_id
                                                        from
                                                            halo.gom_process_master icsr
                                                        where
                                                                icsr.current_revision = 1
                                                            and incident_master_id = icsr.master_id
                                                    )
                                                    and gwti.entity_id = a.entity_id
                                                    and gwti.process_record_revision = (
                                                        select
                                                            icsr.revision
                                                        from
                                                            halo.gom_process_master icsr
                                                        where
                                                                icsr.current_revision = 1
                                                            and incident_master_id = icsr.master_id
                                                    )
                                                    and gwti.wf_task_instance_id in (
                                                        select
                                                            max(gwti2.wf_task_instance_id) wf_task_instance_id
                                                        from
                                                            halo.gom_wf_task_instance gwti2
                                                        group by
                                                            gwti2.wf_task_processrecordid, gwti2.process_record_revision
                                                    )
                                            )
                                    end
                                ) as incident_workflow_state,
                                incident_assigned_user,
                                submissions_assigned_user,
                                submission_country_event_occurence,
                                submission_destination_type,
                                submission_form_type,
                                submission_receiver,
                                receiverid,
                                submission_actual_submission_date,
                                submission_due_date,
                                submission_product,
                                submission_seriousness,
                                submission_fatal,
                                submission_life_threatning,
                                submission_causality,
                                incident_causality_assessment,
                                submission_listedness,
                                -------------------
                                decode(
                                    nvl((
                                        select
                                            max(
                                                case
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '3'
                                                         or gegk9i_i.g_k_9_i_2_r_listedness is null then
                                                        1
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '2' then
                                                        2
                                                    when gegk9i_i.g_k_9_i_2_r_listedness = '1' then
                                                        0
                                                end
                                            )
                                        from
                                            halo.gom_e2br3_g_k_9_i gegk9i_i
                                        where
                                                gegk9i_i.master_id = incident_master_id
                                            and gegk9i_i.revision = incident_revision
                                            and gegk9i_i.entity_id = entity_id
                                            and exists(
                                                select
                                                    1
                                                from
                                                    halo.gom_e2br3_g_k ggk
                                                where
                                                        ggk.g_k_1 = 1
                                                    and ggk.master_id = gegk9i_i.master_id
                                                    and ggk.revision = gegk9i_i.revision
                                                    and ggk.id = gegk9i_i.product_id
                                                    and ggk.entity_id = gegk9i_i.entity_id
                                            )
                                    ),
                                        4),
                                    2,
                                    'UNLISTED',
                                    0,
                                    'LISTED',
                                    1,
                                    'UNKNOWN',
                                    null
                                ) as incident_listedness_d,
                                -------------------
--                                incident_listedness_d,
                                incident_sender_unique_report_id,
                                incident_sender_wwucid,
                                submission_authority_confirmation_date,
                                submission_ack_date,
                                submission_ack_code,
                                submission_ack_message,
                                submission_initial_submission_id,
                                submission_event_llt,
                                submission_license,
                                submission_autoscheduling_rule,
                                submission_license_application_authority_number,
                                submission_device_problem_code,
                                submission_nullification_ammendment,
                                submission_no_submission,
                                submission_no_submission_reason,
                                submission_no_submission_reason_other,
                                submission_late_submission,
                                submission_late_submission_reason,
                                submission_late_submission_reason_other,
                                submission_downgrade,
                                submission_generate_blinded,
                                submission_generate_with_privacy,
                                submission_safety_db_submission_id,
                                master_wf_id
                            from
                                (
                                    select
                                        gpm.master_id                              as master_id,
                                        gpm.revision                               as revision,
                                        (
                                            select
                                                gpm1.master_title
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    nvl(gpm1.master_deactivated, 0) = 0
                                                and gpm1.current_revision = 1
                                                and gpm1.master_id = gpm.master_orgentity_id
--                    AND gpm1.entity_id = gpm.entity_id
                                        )                                          as submission_master_orgentity_id,
                                        (
                                            select
                                                gpm.master_parent_id
                                            from
                                                halo.gom_process_master icsr
                                            where
                                                    icsr.current_revision = 1
                                                and icsr.master_wf_id = 901
                                                and gpm.master_parent_id = icsr.master_id
                                                and icsr.entity_id = gpm.entity_id
                                        )                                          as incident_master_id,
--            (
--             SELECT
--                    gpm.revision
--                FROM
--                    halo.gom_process_master icsr
--                WHERE
--                        icsr.current_revision = 1
--                    AND icsr.master_wf_id = 901
--                    AND gpm.master_parent_id = icsr.master_id
--                    AND icsr.entity_id = gpm.entity_id
--            )
                                        (
                                            case
                                                when ( 161 ) in (
                                                    select
                                                        gpm1.master_wf_id
                                                    from
                                                        halo.gom_process_master gpm1
                                                    where
                                                        gpm1.master_id = gpm.master_parent_id
--                                                and rownum = 1
                                                ) then
                                                    gpc.child_num_25
                                                else
                                                    (
                                                        select
                                                            max(revision)
                                                        from
                                                            halo.gom_process_master
                                                        where
                                                            master_id = gpm.master_parent_id
--and master_workflow_complete = 1
                                                    )
                                            end
                                        )                                          incident_revision,
                                        (
                                            select
                                                gwf1.wf_name
                                            from
                                                halo.gom_wf gwf1
                                            where
                                                gwf1.wf_id = gpm.master_wf_id
--                    AND gwf1.entity_id = gpm.entity_id
                                        )                                          as submission_workflow,
                                        gpm.entity_id                              as entity_id,
                                        (
                                            select
                                                gwf1.wf_name
                                            from
                                                halo.gom_wf gwf1
                                            where
                                                gwf1.wf_id = (
                                                    select
                                                        icsr.master_wf_id
                                                    from
                                                        halo.gom_process_master icsr
                                                    where
                                                            icsr.current_revision = 1
                                                        and gpm.master_parent_id = icsr.master_id
                                                )
--                                                AND gwf1.entity_id = gpm.entity_id
                                        )                                          as incident_workflow,
                                        case
                                            when gpm.master_workflow_complete = 1
                                                 and gpm.master_deactivated != 1 then
                                                'COMPLETED'
                                            else
                                                (
                                                    select
                                                        gwt.wf_task_name
                                                    from
                                                        halo.gom_wf_tasks gwt
                                                    where
                                                        gwt.wf_task_id = gwti.wf_task_instance_taskid
--                    AND gwt.entity_id = gpm.entity_id
                                                )
                                        end                                        as submission_workflow_state,
                                        (
                                            select
                                                icsr.master_user_id
                                            from
                                                halo.gom_process_master icsr
                                            where
                                                    icsr.current_revision = 1
                                                and gpm.master_parent_id = icsr.master_id
--where gpm.master_id = icsr.master_id
                                        )                                          as incident_assigned_user,
                                        gpm.master_user_id                         as submissions_assigned_user,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 1
                                                and lv_numval1 = gpc.child_num_15
                                        )                                          as submission_country_event_occurence,
--            (
--                SELECT
--                    gpm1.master_title
--                FROM
--                    halo.gom_process_master gpm1
--                WHERE
--                        gpm1.master_id = gpm.master_orgentity_dest_id
--                    AND gpm1.revision = gpm.revision
--                    AND gpm1.entity_id = gpm.entity_id
--            )
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    lv_refid = 10
                                                and lv_numval1 = (
                                                    select
                                                        gpm1.master_type
                                                    from
                                                        halo.gom_process_master gpm1
                                                    where
                                                            master_id = gpm.master_orgentity_dest_id
                                                        and current_revision = 1
                                                )
                                        )
--                    AND glv.entity_id = gpm.entity_id
                                                                                  as submission_destination_type,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    lv_refid = 10
                                                and lv_numval1 = gpm.master_type
--                    AND glv.entity_id = gpm.entity_id
                                        )                                          as submission_form_type,
--            (
--                SELECT
--                    e2b_givenname
--                FROM
--                    halo.gom_orgentities
--                WHERE
--                        current_revision = 1
--                    AND orgentities_id = gpm.master_orgentity_id
--            )                                          AS submission_sender,
--            (
--                SELECT
--                    e2b_givenname
--                FROM
--                    halo.gom_orgentities
--                WHERE
--                        current_revision = 1
--                    AND orgentities_id = gpm.master_orgentity_dest_id
--            )
                                        (
                                            select
                                                gpm1.master_title
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    gpm1.master_id = gpm.master_orgentity_dest_id
                                                and gpm1.revision = gpm.revision
                                                and gpm1.entity_id = gpm.entity_id
                                        )                                          as submission_receiver,
                                        (
                                            select
                                                gog.e2b_identifier
                                            from
                                                halo.gom_orgentities gog
                                            where
                                                    gog.orgentities_id = gpm.master_orgentity_dest_id
                                                and current_revision = 1
                                        )                                          as receiverid,
                                        to_char(gpc.child_date_1, 'DD-MON-YYYY')   as submission_actual_submission_date,
                                        to_char(gpm.master_duedate, 'DD-MON-YYYY') as submission_due_date,
                                        (
                                            select
                                                master_title product
                                            from
                                                halo.gom_process_master
                                            where
                                                    master_wf_id = 721 -- products
                                                and master_deactivated = 0
                                                and current_revision = 1
                                                and master_id = gpc.child_num_23
                                        )                                          as submission_product,
--            gpc.child_num_23 as submission_product,
                                        decode(gpc.child_num_12, 1, 'Yes', 'No')   as submission_seriousness,
                                        decode(gpc.child_num_13, 1, 'Yes', 'No')   as submission_fatal,
                                        decode(gpc.child_num_14, 1, 'Yes', 'No')   as submission_life_threatning,
                                        decode(gpc.child_num_8, 1, 'Yes', 'No')    as submission_causality,
                                        (
                                            select
                                                gec.causality_assessment
                                            from
                                                halo.gom_e2br3_c gec
                                            where
                                                    gec.entity_id = gpm.entity_id
                                                and exists (
                                                    select
                                                        gpm.master_parent_id,
                                                        icsr.revision
                                                    from
                                                        halo.gom_process_master icsr
                                                    where
                                                            icsr.current_revision = 1
                                                        and icsr.master_wf_id = 901
                                                        and gpm.master_parent_id = icsr.master_id
                                                        and gec.revision = icsr.revision
                                                        and gec.master_id = gpm.master_parent_id
                                                )
                                        )                                          as incident_causality_assessment,
                                        decode(child_num_9, 1, 'Listed', 2, 'Unlisted',
                                               3, 'Unknown')                       as submission_listedness,
--    NULL
--                                        ( decode(nvl((
--                                            SELECT
--                                                MAX(
--                                                    CASE
--                                                        WHEN gegk9i_i.g_k_9_i_2_r_listedness = '3' THEN
--                                                            1
--                                                        WHEN gegk9i_i.g_k_9_i_2_r_listedness = '2' THEN
--                                                            2
--                                                        WHEN gegk9i_i.g_k_9_i_2_r_listedness = '1' THEN
--                                                            0
--                                                    END
--                                                )
--                                            FROM
--                                                halo.gom_e2br3_g_k_9_i gegk9i_i
--                                            WHERE
--                                                    gegk9i_i.entity_id = gpm.entity_id
--                                                AND EXISTS(
--                                                    SELECT
--                                                        gpm.master_parent_id,
--                                                        icsr.revision
--                                                    FROM
--                                                        halo.gom_process_master icsr
--                                                    WHERE
--                                                            icsr.current_revision = 1
--                                                        AND icsr.master_wf_id = 901
--                                                        AND gpm.master_parent_id = icsr.master_id
--                                                        AND gegk9i_i.revision = icsr.revision
--                                                        AND gegk9i_i.master_id = gpm.master_parent_id
--                                                )
--                                        ),
--                                                     0),
--                                                 2,
--                                                 'Listed',
--                                                 1,
--                                                 'Unlisted',
--                                                 'Unknown') )                               AS incident_listedness_d,
--    NULL
                                        (
                                            select
                                                gec.c_1_1
                                            from
                                                halo.gom_e2br3_c gec
                                            where
                                                    gec.entity_id = gpm.entity_id
                                                and exists (
                                                    select
                                                        gpm.master_parent_id,
                                                        icsr.revision
                                                    from
                                                        halo.gom_process_master icsr
                                                    where
                                                            icsr.current_revision = 1
                                                        and icsr.master_wf_id = 901
                                                        and gpm.master_parent_id = icsr.master_id
                                                        and gec.revision = icsr.revision
                                                        and gec.master_id = gpm.master_parent_id
                                                )
                                        )                                          as incident_sender_unique_report_id,
--    NULL
                                        (
                                            select
                                                gec.c_1_8_1
                                            from
                                                halo.gom_e2br3_c gec
                                            where
                                                    gec.entity_id = gpm.entity_id
                                                and exists (
                                                    select
                                                        gpm.master_parent_id,
                                                        icsr.revision
                                                    from
                                                        halo.gom_process_master icsr
                                                    where
                                                            icsr.current_revision = 1
                                                        and icsr.master_wf_id = 901
                                                        and gpm.master_parent_id = icsr.master_id
                                                        and gec.revision = icsr.revision
                                                        and gec.master_id = gpm.master_parent_id
                                                )
                                        )                                          as incident_sender_wwucid,
                                        to_char(child_date_2, 'DD-MON-YYYY')       as submission_authority_confirmation_date,
--    to_char(child_char255_5, 'DD-MON-YYYY')
                                        child_char255_5                            as submission_ack_date, --check with Alok
                                        child_char255_6                            as submission_ack_code,
                                        child_char4000_1                           as submission_ack_message,
                                        child_num_18                               as submission_initial_submission_id,
                                        (
                                            select
                                                m.llt_name
--                    || ' ('
--                    || m.llt_code
--                    || ')'
                                                 a
                                            from
                                                halo.meddra_low_level_term m
                                            where
                                                    m.language_code = 'EN'
                                                and m.llt_code = child_num_7
                                                and m.meddra_version = (
                                                    select
                                                        max(m.meddra_version)
                                                    from
                                                        halo.meddra_soc_term m
                                                    where
                                                        m.meddra_version is not null
                                                        and m.language_code in ( 'EN' )
                                                )
                                        )                                          as submission_event_llt,
--            child_num_24
                                        (
                                            select
                                                a
                                            from
                                                (
                                                    select
                                                        gpm_l.master_title
                                                        || ' - '
                                                        || lic_type.type
                                                        || ' - '
                                                        || (
                                                            select
                                                                listagg(territory, ', ')
                                                            from
                                                                (
                                                                    select
                                                                        lv_charval1 territory,
                                                                        lv_numval1  territory_id,
                                                                        reg.region_id,
                                                                        reg.region,
                                                                        lv_charval2,
                                                                        lv_charval3
                                                                    from
                                                                        halo.gom_lv
                                                                        left join (
                                                                            select
                                                                                lv_charval1 region,
                                                                                lv_numval1  region_id
                                                                            from
                                                                                halo.gom_lv
                                                                            where
                                                                                lv_refid = 3
                                                                        ) reg on reg.region_id = gom_lv.lv_numval2
                                                                    where
                                                                        gom_lv.lv_refid = 1
                                                                ) vt
--                                    halo.view_territories vt
                                                            where
                                                                territory_id in (
                                                                    select
                                                                        gxt_territory_id
                                                                    from
                                                                        halo.gom_process_master_x_territory x
                                                                    where
                                                                            x.gxt_master_id = gpm_l.master_id
                                                                        and x.gxt_revision = gpm_l.revision
                                                                )
                                                        ) a,
                                                        gpm_l.master_id
                                                    from
                                                             halo.gom_process_master_linked_records x
                                                        join halo.gom_process_master gpm_l on x.linked_master_id = gpm_l.master_id
                                                                                              and x.revision = halo.gom_current_prec_revision
                                                                                              (gpc.child_num_23)
                                                                                              and gpm_l.current_revision = 1
                                                        left join
--                            halo.view_master_types
                                                         (
                                                            select
                                                                lv_charval1 type,
                                                                lv_numval1  type_id,
                                                                lv_numval2  wf_id
                                                            from
                                                                halo.gom_lv
                                                            where
                                                                lv_refid = 10
                                                        )                       lic_type on gpm_l.master_type = lic_type.type_id
                                                                      and gpm_l.current_revision = 1
                                                                      and nvl(gpm_l.master_deactivated, 0) = 0
                                                    where
                                                            gpm_l.master_wf_id = 801
                                                        and x.master_id = gpc.child_num_23
                                                    union
                                                    select
                                                        gpm_l.master_title
                                                        || ' - '
                                                        || lic_type.type
                                                        || ' - '
                                                        || (
                                                            select
                                                                listagg(territory, ', ')
                                                            from
--                                    halo.view_territories vt
                                                                (
                                                                    select
                                                                        lv_charval1 territory,
                                                                        lv_numval1  territory_id,
                                                                        reg.region_id,
                                                                        reg.region,
                                                                        lv_charval2,
                                                                        lv_charval3
                                                                    from
                                                                        halo.gom_lv
                                                                        left join (
                                                                            select
                                                                                lv_charval1 region,
                                                                                lv_numval1  region_id
                                                                            from
                                                                                halo.gom_lv
                                                                            where
                                                                                lv_refid = 3
                                                                        ) reg on reg.region_id = gom_lv.lv_numval2
                                                                    where
                                                                        gom_lv.lv_refid = 1
                                                                ) vt
                                                            where
                                                                territory_id in (
                                                                    select
                                                                        gxt_territory_id
                                                                    from
                                                                        halo.gom_process_master_x_territory x
                                                                    where
                                                                            x.gxt_master_id = gpm_l.master_id
                                                                        and x.gxt_revision = gpm_l.revision
                                                                )
                                                        ) a,
                                                        gpm_l.master_id
                                                    from
                                                        halo.gom_process_master gpm_l
                                                        left join
--                            halo.view_master_types
                                                         (
                                                            select
                                                                lv_charval1 type,
                                                                lv_numval1  type_id,
                                                                lv_numval2  wf_id
                                                            from
                                                                halo.gom_lv
                                                            where
                                                                lv_refid = 10
                                                        )                       lic_type on gpm_l.master_type = lic_type.type_id
                                                    where
                                                            master_id = gpc.child_num_23
                                                        and current_revision = 1
                                                ) b
                                            where
                                                b.master_id = gpc.child_num_24
                                        )                                          as submission_license,
                                        (
                                            select
                                                master_title
                                            from
                                                halo.gom_process_master
                                            where
                                                    master_id = child_num_20
                                                and revision = gpm.revision
--                    AND entity_id = gpm.entity_id
                                        )                                          as submission_autoscheduling_rule,
                                        child_char255_15                           as submission_license_application_authority_number
                                        ,
                                        (
                                            select
                                                lv_charval4
                                                || ' ('
                                                || lv_charval6
                                                || ')'
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 605
                                                and lv_numval1 = child_num_11
                                                and ( lv_charval7 = '01'
                                                      or lv_charval7 is null )
                                        )                                          as submission_device_problem_code,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 504
                                                and lv_numval1 = gpc.child_num_19
                                        )                                          as submission_nullification_ammendment,
                                        decode(gpc.child_num_1, 1, 'Yes', 'No')    as submission_no_submission,
--            child_num_4
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 101
                                                and lv_numval1 = gpc.child_num_4
                                        )                                          as submission_no_submission_reason,
                                        gpc.child_char255_3                        as submission_no_submission_reason_other,
                                        decode(gpc.child_num_2, 1, 'Yes', 'No')    as submission_late_submission,
                                        (
                                            select
                                                lv_charval1
                                            from
                                                halo.gom_lv
                                            where
                                                    lv_refid = 100
                                                and lv_numval1 = gpc.child_num_5
                                        )                                          as submission_late_submission_reason,
                                        gpc.child_char255_2                        as submission_late_submission_reason_other,
                                        decode(gpc.child_num_21, 1, 'Yes', 'No')   as submission_downgrade,
                                        decode(gpc.child_num_3, 0, 'No', 1, 'Yes',
                                               2, 'NA', 3, 'Unknown', 4,
                                               'Not selected')                     as submission_generate_blinded,
                                        decode(gpc.child_num_6, 0, 'No', 1, 'Yes',
                                               2, 'Hide reporter details if consumer (R3 only)', 3, 'Hide reporter, show patient (R3 only)'
                                               , 4,
                                               'Not Selected')                     as submission_generate_with_privacy,
                                        gpc.child_char255_1                        as submission_safety_db_submission_id,
                                        gpm.master_wf_id
                                    from
                                        halo.gom_process_master   gpm
                                        left join halo.gom_process_child    gpc on gpm.master_id = gpc.child_id
                                                                                and gpm.revision = gpc.child_revision
                                                                                and gpm.entity_id = gpc.entity_id
                                        left join halo.gom_wf_task_instance gwti on gpm.master_id = gwti.wf_task_processrecordid
                                                                                    and gpm.master_wf_id = gwti.wf_id
                                                                                    and gwti.entity_id = gpm.entity_id
                                                                                    and gpm.revision = gwti.process_record_revision
                                                                                    and gwti.wf_task_instance_id in (
                                            select
                                                max(gwti2.wf_task_instance_id) wf_task_instance_id
                                            from
                                                halo.gom_wf_task_instance gwti2
                                            group by
                                                gwti2.wf_task_processrecordid, gwti2.process_record_revision
                                        )
                                    where
                                            gpm.master_coreprocess = 3
                                        and gpm.current_revision = 1
                                        and gpm.master_id = v_master_list(indx).master_id
                                        and gpm.revision = v_master_list(indx).revision
                                        and gpm.entity_id = enty_data.entity_id
--            AND enty_data.ENTITY_ID = V_MASTER_LIST(INDX).entity_id
                                ) a
                        ) src on ( src.master_id = tgt.master_id
                                   and src.revision = tgt.revision
                                   and src.entity_id = tgt.entity_id )
                        when matched then update
                        set
--                    t.MASTER_ID                                       = SRC.MASTER_ID                                      ,
                         tgt.incident_master_orgentity_id = src.incident_master_orgentity_id,
                            tgt.submission_master_orgentity_id = src.submission_master_orgentity_id,
                            tgt.incident_master_id = src.incident_master_id,
                            tgt.incident_revision = src.incident_revision,
                            tgt.submission_workflow = src.submission_workflow,
--tgt.ENTITY_ID                                       = SRC.ENTITY_ID                                      ,
                            tgt.incident_workflow = src.incident_workflow,
                            tgt.submission_workflow_state = src.submission_workflow_state,
                            tgt.incident_workflow_state = src.incident_workflow_state,
                            tgt.incident_assigned_user = src.incident_assigned_user,
                            tgt.submissions_assigned_user = src.submissions_assigned_user,
                            tgt.submission_country_event_occurence = src.submission_country_event_occurence,
                            tgt.submission_destination_type = src.submission_destination_type,
                            tgt.submission_form_type = src.submission_form_type,
--tgt.SUBMISSION_SENDER                               = SRC.SUBMISSION_SENDER                              ,
                            tgt.submission_receiver = src.submission_receiver,
                            tgt.receiverid = src.receiverid,
                            tgt.submission_actual_submission_date = src.submission_actual_submission_date,
                            tgt.submission_due_date = src.submission_due_date,
                            tgt.submission_product = src.submission_product,
                            tgt.submission_seriousness = src.submission_seriousness,
                            tgt.submission_fatal = src.submission_fatal,
                            tgt.submission_life_threatning = src.submission_life_threatning,
                            tgt.submission_causality = src.submission_causality,
                            tgt.incident_causality_assessment = src.incident_causality_assessment,
                            tgt.submission_listedness = src.submission_listedness,
                            tgt.incident_listedness_d = src.incident_listedness_d,
                            tgt.incident_sender_unique_report_id = src.incident_sender_unique_report_id,
                            tgt.incident_sender_wwucid = src.incident_sender_wwucid,
                            tgt.submission_authority_confirmation_date = src.submission_authority_confirmation_date,
                            tgt.submission_ack_date = src.submission_ack_date,
                            tgt.submission_ack_code = src.submission_ack_code,
                            tgt.submission_ack_message = src.submission_ack_message,
                            tgt.submission_initial_submission_id = src.submission_initial_submission_id,
                            tgt.submission_event_llt = src.submission_event_llt,
                            tgt.submission_license = src.submission_license,
                            tgt.submission_autoscheduling_rule = src.submission_autoscheduling_rule,
                            tgt.submission_license_application_authority_number = src.submission_license_application_authority_number
                            ,
                            tgt.submission_device_problem_code = src.submission_device_problem_code,
                            tgt.submission_nullification_ammendment = src.submission_nullification_ammendment,
                            tgt.submission_no_submission = src.submission_no_submission,
                            tgt.submission_no_submission_reason = src.submission_no_submission_reason,
                            tgt.submission_no_submission_reason_other = src.submission_no_submission_reason_other,
                            tgt.submission_late_submission = src.submission_late_submission,
                            tgt.submission_late_submission_reason = src.submission_late_submission_reason,
                            tgt.submission_late_submission_reason_other = src.submission_late_submission_reason_other,
                            tgt.submission_downgrade = src.submission_downgrade,
                            tgt.submission_generate_blinded = src.submission_generate_blinded,
                            tgt.submission_generate_with_privacy = src.submission_generate_with_privacy,
                            tgt.submission_safety_db_submission_id = src.submission_safety_db_submission_id
                        when not matched then
                        insert (
                            tgt.master_id,
                            tgt.revision,
                            tgt.incident_master_orgentity_id,
                            tgt.submission_master_orgentity_id,
                            tgt.incident_master_id,
                            tgt.incident_revision,
                            tgt.submission_workflow,
                            tgt.entity_id,
                            tgt.incident_workflow,
                            tgt.submission_workflow_state,
                            tgt.incident_workflow_state,
                            tgt.incident_assigned_user,
                            tgt.submissions_assigned_user,
                            tgt.submission_country_event_occurence,
                            tgt.submission_destination_type,
                            tgt.submission_form_type,
--tgt.SUBMISSION_SENDER                              ,
                            tgt.submission_receiver,
                            tgt.receiverid,
                            tgt.submission_actual_submission_date,
                            tgt.submission_due_date,
                            tgt.submission_product,
                            tgt.submission_seriousness,
                            tgt.submission_fatal,
                            tgt.submission_life_threatning,
                            tgt.submission_causality,
                            tgt.incident_causality_assessment,
                            tgt.submission_listedness,
                            tgt.incident_listedness_d,
                            tgt.incident_sender_unique_report_id,
                            tgt.incident_sender_wwucid,
                            tgt.submission_authority_confirmation_date,
                            tgt.submission_ack_date,
                            tgt.submission_ack_code,
                            tgt.submission_ack_message,
                            tgt.submission_initial_submission_id,
                            tgt.submission_event_llt,
                            tgt.submission_license,
                            tgt.submission_autoscheduling_rule,
                            tgt.submission_license_application_authority_number,
                            tgt.submission_device_problem_code,
                            tgt.submission_nullification_ammendment,
                            tgt.submission_no_submission,
                            tgt.submission_no_submission_reason,
                            tgt.submission_no_submission_reason_other,
                            tgt.submission_late_submission,
                            tgt.submission_late_submission_reason,
                            tgt.submission_late_submission_reason_other,
                            tgt.submission_downgrade,
                            tgt.submission_generate_blinded,
                            tgt.submission_generate_with_privacy,
                            tgt.submission_safety_db_submission_id )
                        values
                            ( src.master_id,
                              src.revision,
                              src.incident_master_orgentity_id,
                              src.submission_master_orgentity_id,
                              src.incident_master_id,
                              src.incident_revision,
                              src.submission_workflow,
                              src.entity_id,
                              src.incident_workflow,
                              src.submission_workflow_state,
                              src.incident_workflow_state,
                              src.incident_assigned_user,
                              src.submissions_assigned_user,
                              src.submission_country_event_occurence,
                              src.submission_destination_type,
                              src.submission_form_type,
--SRC.SUBMISSION_SENDER                              ,
                              src.submission_receiver,
                              src.receiverid,
                              src.submission_actual_submission_date,
                              src.submission_due_date,
                              src.submission_product,
                              src.submission_seriousness,
                              src.submission_fatal,
                              src.submission_life_threatning,
                              src.submission_causality,
                              src.incident_causality_assessment,
                              src.submission_listedness,
                              src.incident_listedness_d,
                              src.incident_sender_unique_report_id,
                              src.incident_sender_wwucid,
                              src.submission_authority_confirmation_date,
                              src.submission_ack_date,
                              src.submission_ack_code,
                              src.submission_ack_message,
                              src.submission_initial_submission_id,
                              src.submission_event_llt,
                              src.submission_license,
                              src.submission_autoscheduling_rule,
                              src.submission_license_application_authority_number,
                              src.submission_device_problem_code,
                              src.submission_nullification_ammendment,
                              src.submission_no_submission,
                              src.submission_no_submission_reason,
                              src.submission_no_submission_reason_other,
                              src.submission_late_submission,
                              src.submission_late_submission_reason,
                              src.submission_late_submission_reason_other,
                              src.submission_downgrade,
                              src.submission_generate_blinded,
                              src.submission_generate_with_privacy,
                              src.submission_safety_db_submission_id );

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
--                PARAMETER = 'ICSR_SUB_PL_LAST_RUN'
--				AND ENTITY_ID = enty_data.ENTITY_ID;
--
--            COMMIT;
--        EXCEPTION
--            WHEN OTHERS THEN
--                ROLLBACK;
--                PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_MART_ERROR_LOG('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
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
        v_db_object varchar2(4000) := 'PKG_MART_SUBMISSION_PER_LINE_IMPORT.PROC_MART_ACTIVITY_LOG';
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

end pkg_mart_submission_per_line_import_old_v1;
/

