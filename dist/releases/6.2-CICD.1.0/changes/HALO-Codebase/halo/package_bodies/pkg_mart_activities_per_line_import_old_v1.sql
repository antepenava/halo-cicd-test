-- liquibase formatted sql
-- changeset HALO:1764246389435 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_mart_activities_per_line_import_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_mart_activities_per_line_import_old_v1.sql:null:59f83653ad4fb0a77bdbc16ba5528c1510db6131:create

create or replace package body halo.pkg_mart_activities_per_line_import_old_v1 as

    procedure proc_incr_load is
/******************************************************************************
   NAME:       proc_incr_load
   PURPOSE:    ETL Procedure for data refresh in Product table ICSR_ACTIVITIES_PER_LINE
   AUTHOR:     Ritu
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/09/18  Ritu     1. Created this Procedure
******************************************************************************/
        v_db_object     varchar2(4000) := 'PKG_MART_ACTIVITIES_PER_LINE_IMPORT.PROC_INCR_LOAD';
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
            master_coreprocess = 1;
--            AND last_modified_date >= v_last_run;
    begin
        gom_set_session_tz;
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
--            INTO v_last_run
--            FROM
--                halo.dimension_configuration
--            WHERE
--                parameter = 'ICSR_ACTIVITIES_PL_LAST_RUN'
--                AND ENTITY_ID = enty_data.ENTITY_ID;
--        EXCEPTION
--        WHEN NO_DATA_FOUND THEN
--          INSERT INTO halo.dimension_configuration
--                (PARAMETER, VALUE, ENTITY_ID) VALUES ('ICSR_ACTIVITIES_PL_LAST_RUN', TO_CHAR((CURRENT_TIMESTAMP-INTERVAL '10' YEAR), 'DD-MM-YY HH24:MI:SS'),enty_data.ENTITY_ID)
--                RETURNING CURRENT_TIMESTAMP-INTERVAL '10' YEAR INTO V_LAST_RUN;
--            WHEN OTHERS THEN
--                pkg_mart_activities_per_line_import.proc_mart_error_log('ERROR WHILE FETCHING LAST RUN DATE FROM dimension_configuration TABLE '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
--
--                RETURN;
--        END;
    --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
--        BEGIN
--            SELECT
--                --TO_TIMESTAMP(to_char(systimestamp, 'DD-MM-YY HH:MI:SS AM'))
--                systimestamp
--            INTO v_current_run
--            FROM
--                dual;
--
--        EXCEPTION
--            WHEN OTHERS THEN
--                pkg_mart_activities_per_line_import.proc_mart_error_log('ERROR WHILE FETCHING CURRENT DATE '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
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
                        merge into halo.icsr_activities_per_line tgt
                        using (
                            select
                                incident_master_id,
                                master_orgentity_id,
                                record_revision,
                                assigned_user,
                                workflow,
                                incident_priority,
                                action_master_id,
                                current_workflow_state,
                                action_argus_case_num,
                                action_argus_sequence_number,
                                action_group_id_d,
                                action_type_id_d,
                                action_assigned_user,
                                action_status_id_d,
                                action_description,
                                action_open_date,
                                action_due_date,
                                action_completion_date,
                                action_last_updated,
                                incident_seriousness,
                                incident_causality_assessment,
                                incident_listedness_d,
                                incident_event_meddra_llt_d,
                                incident_study_type,
                                incident_study_number,
                                case
                                    when incident_seriousness = 'Yes'
                                         and nvl((
                                        select
                                            min(nvl(lv.lv_charval1, 1))
                                        from
                                            halo.gom_lv            lv,
                                            halo.gom_e2br3_g_k_9_i gegk9i_i
                                        where
                                                gegk9i_i.master_id = incident_master_id
                                            and gegk9i_i.revision = record_revision
                                            and gegk9i_i.entity_id = a.action_entity_id
                                            and lv.lv_refid = 524
                                            and lv.lv_charval2 = gegk9i_i.g_k_9_i_2_r_3
                                    ),
                                                 1) in ( 1, null )
                                         and incident_listedness_d in ( 'UNLISTED', 'UNKNOWN' ) then
                                        'SUSAR'
                                    else
                                        'Non-SUSAR'
                                end as susar_d,
                                incident_report_type,
                                incident_seriousness_d1,
                                action_entity_id
                            from
                                (
                                    select
                                        gpm.master_id                                               as incident_master_id,
                                        (
                                            select
                                                gpm1.master_title
                                            from
                                                halo.gom_process_master gpm1
                                            where
                                                    nvl(gpm1.master_deactivated, 0) = 0
                                                and gpm1.current_revision = 1
                                                and gpm1.master_id = gpm.master_orgentity_id
                                        )                                                           as master_orgentity_id,
                                        gpm.revision                                                as record_revision,
                                        gpm.master_user_id                                          as assigned_user,
                                        (
                                            select
                                                gwf1.wf_name
                                            from
                                                halo.gom_wf gwf1
                                            where
                                                gwf1.wf_id = gpm.master_wf_id
--                                                AND gwf1.entity_id = gpm.entity_id
                                        )                                                           as workflow,
                                        gpm.master_priority                                         as incident_priority,
                                        gma.id                                                      as action_master_id,
                                        case
                                            when gwti.wf_task_instance_completed = 0 then
                                                (
                                                    select
                                                        gwt.wf_task_name
                                                    from
                                                        halo.gom_wf_tasks gwt
                                                    where
                                                        gwt.wf_task_id = gwti.wf_task_instance_taskid
--                                                        AND gwt.entity_id = gpm.entity_id
                                                )
                                            else
                                                'COMPLETED'
                                        end                                                         as current_workflow_state,
                                        gma.argus_case_num                                          as action_argus_case_num,
                                        gma.argus_seq_num                                           as action_argus_sequence_number,
                                        (
                                            select
                                                gu.usergroup_name
                                            from
                                                halo.gom_usergroups gu
                                            where
                                                gu.usergroup_id = gma.item_group_id
--                                                AND gu.entity_id = gpm.entity_id
                                        )                                                           as action_group_id_d,
                                        (
                                            select
                                                lv.lv_charval1
                                            from
                                                halo.gom_lv lv
                                            where
                                                    lv.lv_numval1 = gma.action_type_id
                                                and lv.lv_refid = 104510
                                        )                                                           as action_type_id_d,
                                        (
                                            select
                                                gu.user_login_id
                                            from
                                                halo.gom_users gu
                                            where
                                                    gma.item_responsible_user_id = gu.user_id
                                                and gpm.entity_id = gu.entity_id
                                        )                                                           as action_assigned_user,
                                        (
                                            select
                                                lv.lv_charval1
                                            from
                                                halo.gom_lv lv
                                            where
                                                    lv.lv_numval1 = gma.action_status_id
                                                and lv.lv_refid = 104515
                                        )                                                           as action_status_id_d,
                                        gma.action_description                                      as action_description,
                                        to_char(gma.item_open_date, 'DD-MON-YYYY HH24:MM:SS')       as action_open_date,
                                        to_char(gma.item_due_date, 'DD-MON-YYYY HH24:MM:SS')        as action_due_date,
                                        to_char(gma.item_completion_date, 'DD-MON-YYYY HH24:MM:SS') as action_completion_date,
                                        to_char(gma.last_modified_date, 'DD-MON-YYYY HH24:MM:SS')   as action_last_updated,
                                        decode(geh.case_ser_calculated, 'Serious', 'Yes', 'No')     as incident_seriousness,
                                        gec.causality_assessment                                    as incident_causality_assessment, --can't be decoded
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
                                                        gegk9i_i.master_id = gpm.master_id
                                                    and gegk9i_i.revision = gpm.revision
                                                    and gegk9i_i.entity_id = gpm.entity_id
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
                                        )                                                           as incident_listedness_d,
                                        (
                                            select
                                                listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                                                order by                   --changed(add trucate)
                                                    gee.sort_order
                                                )
                                            from
                                                halo.meddra_low_level_term mllt,
                                                halo.gom_e2br3_e           gee
                                            where
                                                    gee.master_id = gpm.master_id
                                                and gee.revision = gpm.revision
                                                and gee.entity_id = gpm.entity_id
                                                and mllt.llt_code = gee.e_i_2_1b
                                                and mllt.meddra_version = gee.e_i_2_1a
                                                and mllt.language_code = 'EN'
                                            group by
                                                gee.master_id,
                                                gee.revision
                                        )                                                           as incident_event_meddra_llt_d,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_refid = 506
                                                and glv.lv_numval1 = gec.c_5_4
                                        )                                                           as incident_study_type,
                                        gec.c_5_3                                                   as incident_study_number,
--    null                                                AS susar_d,
                                        (
                                            select
                                                glv.lv_charval1
                                            from
                                                halo.gom_lv glv
                                            where
                                                    glv.lv_refid = 500
                                                and glv.lv_numval1 = gec.c_1_3
                                        )                                                           as incident_report_type,
                                        decode(
                                            nvl((
                                                select
                                                    max(
                                                        case
                                                            when upper(gee.e_i_3_2a) = 'TRUE' then
                                                                2
                                                            when upper(gee.e_i_3_2b) = 'TRUE' then
                                                                2
                                                            when upper(gee.e_i_3_2c) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2d) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2e) = 'TRUE' then
                                                                1
                                                            when upper(gee.e_i_3_2f) = 'TRUE' then
                                                                1
                                                            else
                                                                0
                                                        end
                                                    )
                                                from
                                                    halo.gom_e2br3_e gee
                                                where
                                                        gee.master_id = gpm.master_id
                                                    and gee.revision = gpm.revision
                                                    and gee.entity_id = gpm.entity_id
                                            ),
                                                0),
                                            2,
                                            'SERIOUS (F-LT)',
                                            1,
                                            'SERIOUS (NON-F-LT)',
                                            'NON-SERIOUS'
                                        )                                                           as incident_seriousness_d1,
                                        gpm.entity_id                                               as action_entity_id -- not present in gma table
                                    from
                                             halo.gom_process_master gpm
                                        join halo.gom_master_action    gma on gpm.master_id = gma.master_id
                                        left join halo.gom_e2br3_c          gec on gpm.master_id = gec.master_id
                                                                          and gpm.revision = gec.revision
                                                                          and gec.entity_id = gpm.entity_id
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
                                                                                    and gwti.entity_id = gpm.entity_id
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
                                    where
                                            gpm.master_coreprocess = 1
                                        and gpm.master_deactivated != 1
                                        and gpm.master_id = v_master_list(indx).master_id
                                        and gpm.revision = v_master_list(indx).revision
                                        and gpm.entity_id = enty_data.entity_id
--    AND enty_data.ENTITY_ID = v_master_list(indx).entity_id
                                ) a
                        ) src on ( src.incident_master_id = tgt.incident_master_id
                                   and src.record_revision = tgt.record_revision
                                   and src.action_entity_id = tgt.action_entity_id
                                   and src.action_master_id = tgt.action_master_id )
                        when matched then update
                        set
--                    tgt.incident_master_id = src.incident_master_id,
                         tgt.master_orgentity_id = src.master_orgentity_id,
--					tgt.record_revision = src.record_revision,
                            tgt.assigned_user = src.assigned_user,
                            tgt.workflow = src.workflow,
                            tgt.incident_priority = src.incident_priority,
--					tgt.action_master_id = src.action_master_id,
                            tgt.current_workflow_state = src.current_workflow_state,
                            tgt.action_argus_case_num = src.action_argus_case_num,
                            tgt.action_argus_sequence_number = src.action_argus_sequence_number,
                            tgt.action_group_id_d = src.action_group_id_d,
                            tgt.action_type_id_d = src.action_type_id_d,
                            tgt.action_assigned_user = src.action_assigned_user,
                            tgt.action_status_id_d = src.action_status_id_d,
                            tgt.action_description = src.action_description,
                            tgt.action_open_date = src.action_open_date,
                            tgt.action_due_date = src.action_due_date,
                            tgt.action_completion_date = src.action_completion_date,
                            tgt.action_last_updated = src.action_last_updated,
                            tgt.incident_seriousness = src.incident_seriousness,
                            tgt.incident_causality_assessment = src.incident_causality_assessment,
                            tgt.incident_listedness_d = src.incident_listedness_d,
                            tgt.incident_event_meddra_llt_d = src.incident_event_meddra_llt_d,
                            tgt.incident_study_type = src.incident_study_type,
                            tgt.incident_study_number = src.incident_study_number,
                            tgt.susar_d = src.susar_d,
                            tgt.incident_report_type = src.incident_report_type,
                            tgt.incident_seriousness_d1 = src.incident_seriousness_d1
--					tgt.action_entity_id = src.action_entity_id
                    --WHERE
                        --SRC.LAST_MODIFY_DT <> TGT.LAST_MODIFY_DT
                        when not matched then
                        insert (
                            tgt.incident_master_id,
                            tgt.master_orgentity_id,
                            tgt.record_revision,
                            tgt.assigned_user,
                            tgt.workflow,
                            tgt.incident_priority,
                            tgt.action_master_id,
                            tgt.current_workflow_state,
                            tgt.action_argus_case_num,
                            tgt.action_argus_sequence_number,
                            tgt.action_group_id_d,
                            tgt.action_type_id_d,
                            tgt.action_assigned_user,
                            tgt.action_status_id_d,
                            tgt.action_description,
                            tgt.action_open_date,
                            tgt.action_due_date,
                            tgt.action_completion_date,
                            tgt.action_last_updated,
                            tgt.incident_seriousness,
                            tgt.incident_causality_assessment,
                            tgt.incident_listedness_d,
                            tgt.incident_event_meddra_llt_d,
                            tgt.incident_study_type,
                            tgt.incident_study_number,
                            tgt.susar_d,
                            tgt.incident_report_type,
                            tgt.incident_seriousness_d1,
                            tgt.action_entity_id )
                        values
                            ( src.incident_master_id,
                              src.master_orgentity_id,
                              src.record_revision,
                              src.assigned_user,
                              src.workflow,
                              src.incident_priority,
                              src.action_master_id,
                              src.current_workflow_state,
                              src.action_argus_case_num,
                              src.action_argus_sequence_number,
                              src.action_group_id_d,
                              src.action_type_id_d,
                              src.action_assigned_user,
                              src.action_status_id_d,
                              src.action_description,
                              src.action_open_date,
                              src.action_due_date,
                              src.action_completion_date,
                              src.action_last_updated,
                              src.incident_seriousness,
                              src.incident_causality_assessment,
                              src.incident_listedness_d,
                              src.incident_event_meddra_llt_d,
                              src.incident_study_type,
                              src.incident_study_number,
                              src.susar_d,
                              src.incident_report_type,
                              src.incident_seriousness_d1,
                              src.action_entity_id );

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
        --------------------delete for product or event from dimension
            begin
                delete from halo.icsr_activities_per_line a
                where
                        a.action_entity_id = enty_data.entity_id
                    and not exists (
                        select
                            gpm.master_id,
                            gpm.revision,
                            gma.id,
                            gpm.entity_id
                        from
                                 halo.gom_process_master gpm
                            join halo.gom_master_action gma on gpm.master_id = gma.master_id
                                                               and gpm.entity_id = gma.entity_id
                        where
                                gpm.master_coreprocess = 1
                            and gpm.master_deactivated != 1
                            and a.incident_master_id = gpm.master_id
                            and a.action_master_id = gma.id
                            and a.record_revision = gpm.revision
                    );

            exception
                when others then
                    rollback;
                    proc_mart_error_log('ERROR WHILE Deleting events records from dimension. '
                                        || ' '
                                        || sqlerrm
                                        || ' '
                                        || sqlcode
                                        || ' '
                                        || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);

            end;
--------------
--        BEGIN
--            UPDATE halo.dimension_configuration
--            SET
--                value = v_current_run
--            WHERE
--                parameter = 'ICSR_ACTIVITIES_PL_LAST_RUN'
--                AND ENTITY_ID = enty_data.ENTITY_ID;
--            COMMIT;
--        EXCEPTION
--            WHEN OTHERS THEN
--                ROLLBACK;
--                pkg_mart_activities_per_line_import.proc_mart_error_log('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
--                                                                || ' '
--                                                                || sqlerrm
--                                                                || ' '
--                                                                || sqlcode
--                                                                || ' '
--                                                                || dbms_utility.format_error_backtrace, v_db_object, enty_data.entity_id);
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
   AUTHOR:     Ritu

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/09/18  Ritu     1. Created this Procedure
******************************************************************************/
        v_db_object varchar2(4000) := 'PKG_MART_ACTIVITIES_PER_LINE_IMPORT.PROC_MART_ACTIVITY_LOG';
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
   AUTHOR:     Ritu

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/09/18  Ritu    1. Created this Procedure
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

end pkg_mart_activities_per_line_import_old_v1;
/

