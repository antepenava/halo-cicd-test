-- liquibase formatted sql
-- changeset HALO:1764243447410 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\func_report_list_criteria_aggr.sql
-- sqlcl_snapshot src/database/halo/functions/func_report_list_criteria_aggr.sql:null:3984f6e6623d812174a609bb1aeba66f6a1533bd:create

create or replace function halo.func_report_list_criteria_aggr (
    i_master_id      in number,
    input_param      in number,
    i_template_param in number default 0 --Added as per HLP-11340
) return  --varchar
 typ_report_criteria_list
------------------------------------------------
-- Purpose:            Supporting function - handles filters related to page 182
-- Input/Output:       i_master_id: Id of the filter record
-- Version:            1.0 Created, Aryan Goel, 23-sep-2024
--                     2.0 Modified as per HLP-11340 , Utkarsh, 16-Dec-2024
--                     3.0 Modified as per HLP-11479 , Utkarsh, 04-Feb-2025
--                     4.0 Modified as per HLP-12005 , Utkarsh, 20-Feb-2025
--                     5.0 Modified as per HLP-13098 , Utkarsh, 03-Jun-2025
--                     6.0 Modified as per HLP-12090 , Utkarsh, 16-Jul-2025

------------------------------------------------
 is

    l_master_list          halo.typ_report_criteria_list;
    child_num_30           gom_process_child.child_num_30%type;
    child_date_1           gom_process_child.child_date_1%type;
    child_date_2           gom_process_child.child_date_2%type;
    child_date_3           gom_process_child.child_date_3%type;
    child_char255_21       gom_process_child.child_char255_21%type;
    child_char255_35       gom_process_child.child_char255_35%type;
    child_num_20           gom_process_child.child_num_20%type;
    child_char4000_5       gom_process_child.child_char4000_5%type;
    child_char4000_7       gom_process_child.child_char4000_7%type;
    child_char255_11       gom_process_child.child_char255_11%type;
    child_char255_12       gom_process_child.child_char255_12%type;
    child_char255_13       gom_process_child.child_char255_13%type;
    child_char255_14       gom_process_child.child_char255_14%type;
    child_char255_15       gom_process_child.child_char255_15%type;
    child_char255_16       gom_process_child.child_char255_16%type;
    child_char255_17       gom_process_child.child_char255_17%type;
    child_char255_20       gom_process_child.child_char255_20%type;
    child_char4000_2       gom_process_child.child_char4000_2%type;
    child_char4000_1       gom_process_child.child_char4000_1%type;
    child_char4000_4       gom_process_child.child_char4000_4%type;
    child_char255_22       gom_process_child.child_char255_22%type;
    child_char4000_6       gom_process_child.child_char4000_6%type;
    child_num_21           gom_process_child.child_num_21%type;
    child_char255_6        gom_process_child.child_char255_6%type;
    child_char255_8        gom_process_child.child_char255_8%type;
    child_char255_10       gom_process_child.child_char255_10%type;
    child_char255_18       gom_process_child.child_char255_18%type;
    child_char255_9        gom_process_child.child_char255_9%type;
    child_char255_5        gom_process_child.child_char255_5%type;
    child_char255_7        gom_process_child.child_char255_7%type;
    child_char255_23       gom_process_child.child_char255_23%type;
    child_char255_24       gom_process_child.child_char255_24%type;
    child_char255_38       gom_process_child.child_char255_38%type;
    child_char255_39       gom_process_child.child_char255_39%type;
    child_char4000_8       gom_process_child.child_char4000_8%type;
    child_char4000_10      gom_process_child.child_char4000_10%type;
    child_char255_37       gom_process_child.child_char255_37%type;
    child_char255_4        gom_process_child.child_char255_4%type;
    child_char255_30       gom_process_child.child_char255_30%type;
    child_char255_31       gom_process_child.child_char255_31%type;
    child_num_2            gom_process_child.child_num_2%type;
    meddraversion          meddra_low_level_term.meddra_version%type;
    child_char255_28       gom_process_child.child_char255_28%type;
    child_char255_29       gom_process_child.child_char255_29%type;
    child_char4000_3       gom_process_child.child_char4000_3%type;
    child_char4000_9       gom_process_child.child_char4000_9%type;
    child_char255_36       gom_process_child.child_char255_36%type;
    flt_flg                number := 0;
    v_sql                  varchar2(32000);
    v_recordstatecond      varchar2(500) := '';
    l_linkedconfigid       number;
    l_linkedconfigrevision number;

--   sql_filter SYS_REFCURSOR;
begin
--    halo_ctx.set_context('HALO_ENTITY_ID', 2);
    begin
        select
            child_num_25,
            gom_current_prec_revision(child_num_25)
        into
            l_linkedconfigid,
            l_linkedconfigrevision
        from
            halo.gom_process_child
        where
                child_id = i_master_id
            and child_revision = gom_current_prec_revision(i_master_id);

    exception
        when others then
            l_linkedconfigid := null;
            l_linkedconfigrevision := null;
    end;

    begin
        select
            child_num_20,
            child_num_21,
            child_num_30,
            child_date_1,
--            child_date_2,
 --fixed as per report template
            nvl(child_date_2, sysdate),
            child_date_3,
            child_char4000_2,
            child_char255_5,
            child_char255_6,
            child_char255_7,
            child_char255_8,
            child_char255_9,
            child_char255_10,
            decode(child_char255_11, 'Yes', 'TRUE', 'DNDL')                     child_char255_11,
            decode(child_char255_12, 'Yes', 'TRUE', 'DNDL')                     child_char255_12,
            decode(child_char255_13, 'Yes', 'TRUE', 'DNDL')                     child_char255_13,
            decode(child_char255_14, 'Yes', 'TRUE', 'DNDL')                     child_char255_14,
            decode(child_char255_15, 'Yes', 'TRUE', 'DNDL')                     child_char255_15,
            decode(child_char255_16, 'Yes', 'TRUE', 'DNDL')                     child_char255_16,
            decode(child_char255_17, 'Non-serious', 'TRUE', 'DNDL')             child_char255_17,
            child_char255_18,
            child_char255_20,
            child_char255_21,
            replace(child_char255_35, '''', '"'),
            decode(
                to_char(child_char255_22),
                '1',
                'TRUE',
                'FALSE'
            )                                                                   child_char255_22,
            child_char255_23,
            child_char255_24,
            child_char4000_1,
            child_char4000_4,
            child_char4000_5,
            child_char4000_6,
            child_char4000_7,
            halo.gom_get_common_profile_value('Dictionaries', 'MedDRA version') meddraversion,
--            decode(child_char255_28, 'Male', '1', 'Female','2','3') child_char255_28,
            child_char255_28,
            child_char255_29,
            child_char4000_3,
            child_char4000_9,
            child_char255_38,
            child_char255_39,
            child_char4000_8,
            child_char255_36,
            child_char4000_10,
            child_char255_37,
            child_char255_4,
            child_char255_30,
            child_char255_31,
            child_num_2
        into
            child_num_20,
            child_num_21,
            child_num_30,
            child_date_1,
            child_date_2,
            child_date_3,
            child_char4000_2,
            child_char255_5,
            child_char255_6,
            child_char255_7,
            child_char255_8,
            child_char255_9,
            child_char255_10,
            child_char255_11,
            child_char255_12,
            child_char255_13,
            child_char255_14,
            child_char255_15,
            child_char255_16,
            child_char255_17,
            child_char255_18,
            child_char255_20,
            child_char255_21,
            child_char255_35,
            child_char255_22,
            child_char255_23,
            child_char255_24,
            child_char4000_1,
            child_char4000_4,
            child_char4000_5,
            child_char4000_6,
            child_char4000_7,
            meddraversion,
            child_char255_28,
            child_char255_29,
            child_char4000_3,
            child_char4000_9,
            child_char255_38,
            child_char255_39,
            child_char4000_8,
            child_char255_36,
            child_char4000_10,
            child_char255_37,
            child_char255_4,
            child_char255_30,
            child_char255_31,
            child_num_2
        from
            halo.gom_process_child data_conf
        where
                data_conf.page_id = '143'
            and data_conf.child_id = nvl(l_linkedconfigid, i_master_id)
            and child_revision = nvl(l_linkedconfigrevision,
                                     gom_current_prec_revision(i_master_id));

        flt_flg := 1;
    exception
        when others then
            raise;
    end;
------------ HLP-11340-------------------
    if
        ( i_template_param = 1 )
        and ( child_date_3 is not null )
    then
        child_date_1 := child_date_3;
    end if;
------------------------------------------
    if input_param = 0 then
        if flt_flg = 1 then
            v_sql := '
        SELECT
        obj_report_criteria_list(gm.master_id, gm.revision,NULL,NULL)
        FROM
        gom_process_master gm
--        join GOM_E2BR3_G_K gk on gm.master_id = gk.master_id
--                                           and gm.revision = gk.revision
--                                            AND g_k_1 IN (1,4,3)
--        join gom_e2br3_e e2br3_e  on  e2br3_e.master_id = gm.master_id
--                                     AND e2br3_e.revision = gm.revision
        WHERE gm.master_wf_id in (901) ';

--        nvl(gm.master_deactivated, 0) = 0';
            if child_num_2 = 0 then -- active only
                v_sql := v_sql || ' and nvl(gm.master_deactivated, 0) = 0';
            elsif child_num_2 = 1 then -- inactive only
                v_sql := v_sql || ' and gm.master_deactivated = 1';
            end if; -- ending for child_num_2(nullified record)

            if child_num_21 = 1 then -- Completed only
                v_sql := v_sql || ' and nvl(gm.master_workflow_complete, 0) = 1 ';
            elsif child_num_21 = 2 then -- Current only
                v_sql := v_sql || ' and gm.current_revision = 1 ';
            end if; -- ending for child_num_21(Record State)

            if nvl(child_num_20, 0) != 1 then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND not exists
            (
            SELECT
               1
            FROM
                gom_process_master_x_keywords x
            WHERE
                x.master_id = gm.master_id
                AND x.context =  '
                         || '''CLASSIFICATION'''
                         || '
                AND x.keyword =  '
                         || '''Non-valid'''
                         || '
        ) ';
            end if; -- Include invalid cases()
            if child_char4000_5 is not null then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND  exists
                 (
            SELECT
                1
            FROM
                gom_process_master_x_keywords x
            WHERE
                    x.master_id = gm.master_id
                AND ( x.context = '
                         || '''CLASSIFICATION'''
                         || '
                      OR x.context = '
                         || '''TAG'''
                         || ')
                AND x.keyword IN  (
                    SELECT
                        regexp_substr('''
                         || child_char4000_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                )
        ) ';
            end if; -- Include invalid cases(Keywords to include)
            if child_char4000_7 is not null then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND  not exists
         (
            SELECT
                1
            FROM
                gom_process_master_x_keywords x
            WHERE
                    x.master_id = gm.master_id
                AND ( x.context = '
                         || '''CLASSIFICATION'''
                         || '
                      OR x.context = '
                         || '''TAG'''
                         || ')
                AND x.keyword IN  (
                    SELECT
                        regexp_substr('''
                         || child_char4000_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                )
        ) ';
            end if; -- Exclude invalid cases(Key words to exclude)
            if child_num_30 = 0 then
        --updated as per HLP-10276
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '

AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            WHERE           substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                            and substr(gec.c_1_4, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
                WHERE       substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''

                            and substr(gec.c_1_4, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                            and substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--          )
        ';
                end if;
            elsif child_num_30 = 2 then
        --updated as per HLP-10276
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--                gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--                join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--                '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
                WHERE
                                 substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                                and substr(gec.c_1_5, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
                ';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            WHERE
                              substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                             and substr(gec.c_1_5, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                             and  substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')';
                end if;
            elsif child_num_30 = 1 then ---Completion date
          --updated as per HLP-10276
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gi.process_record_revision ) FROM gom_wf_task_instance gi
--                           join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
--                            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            join gom_wf_task_instance gi
            on mas.master_id = gi.wf_task_processrecordid
            and mas.revision = gi.process_record_revision
                           WHERE
                            gi.wf_task_instance_completed = 1
                           and gi.wf_task_instance_wfcomplete = 1
                           and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT xmax ( gi.process_record_revision ) FROM gom_wf_task_instance gi
--                            join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
--                            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
              join gom_wf_task_instance gi -- changed by utkarsh
            on mas.master_id = gi.wf_task_processrecordid
            and mas.revision = gi.process_record_revision
                           WHERE
--                           gi.wf_task_processrecordid = gm.master_id
                           gi.wf_task_instance_completed = 1
                           AND gi.wf_task_instance_wfcomplete = 1
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || ''' ';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')';
                end if;
            end if; --ending  CHILD_NUM_30
            if child_char255_20 is not null then
                v_sql := v_sql
                         || '
             AND EXISTS
                   ( select 1 from GOM_E2BR3_G_K gk, GOM_LV glp
                         where glp.LV_REFID = 514
                         and gk.G_K_1 =  glp.LV_NUMVAL1
                         and gk.master_id = gm.master_id
                         and gk.revision=gm.revision
                         and glp.LV_CHARVAL1 in  (
                            SELECT
                                regexp_substr('''
                         || child_char255_20
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_20
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if; -- ending for CHILD_CHAR255_20
--            IF child_char255_21 IS NOT NULL THEN
--                v_sql := v_sql
--                         || '
--            AND (gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec, GOM_LV GL
--                        WHERE gec.master_id = gm.master_id
--                        AND GL.LV_REFID = 500 AND GL.LV_NUMVAL1 =gec.C_1_3
--                        and GL.LV_CHARVAL1 in
--                        (SELECT
--                                regexp_substr('''
--                         || child_char255_21
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level)
--                            FROM dual
--                            CONNECT BY
--                                regexp_substr('''
--                         || child_char255_21
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level) IS NOT NULL
--                        )
--                        )
--              )';
--            END IF; -- ending for child_char255_21(Case types)
            if child_char255_21 is not null then
                v_sql := v_sql
                         || '
                    AND EXISTS (SELECT 1 FROM gom_e2br3_c gec, GOM_LV GL
                                WHERE gec.master_id = gm.master_id
                                and gec.revision = gm.revision
                                AND GL.LV_REFID = 500 AND GL.LV_NUMVAL1 =gec.C_1_3
                                and GL.LV_CHARVAL1 in
                                (SELECT
                                        regexp_substr('''
                         || child_char255_21
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                    FROM dual
                                    CONNECT BY
                                        regexp_substr('''
                         || child_char255_21
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                )
                                )
              ';
            end if; -- ending for child_char255_21(Case types)
--            IF child_char255_35 IS NOT NULL THEN
--                v_sql := v_sql
--                         || '
--            AND (gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec, GOM_LV GL
--                        WHERE gec.master_id = gm.master_id
--                        AND GL.LV_REFID = 506 AND GL.LV_NUMVAL1 =gec.C_5_4
--                         and  replace(GL.LV_CHARVAL1,'''''''',''"'') in
--                        (SELECT
--                                regexp_substr('''
--                         || child_char255_35
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level)
--                            FROM dual
--                            CONNECT BY
--                                regexp_substr('''
--                         || child_char255_35
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level) IS NOT NULL
--                        )
--                        )
--              )';
--            END IF; -- ending for CHILD_CHAR255_35(study case types)
            if child_char255_35 is not null then
                v_sql := v_sql
                         || '
                 AND EXISTS(SELECT 1 FROM gom_e2br3_c gec, GOM_LV GL
                        WHERE gec.master_id = gm.master_id
                        and gec.revision = gm.revision
                        AND GL.LV_REFID = 506 AND GL.LV_NUMVAL1 =gec.C_5_4
                         and  replace(GL.LV_CHARVAL1,'''''''',''"'') in
                        (SELECT
                                regexp_substr('''
                         || child_char255_35
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_35
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                        )
              ';
            end if; -- ending for CHILD_CHAR255_35(study case types)
            if child_char4000_2 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_process_master  gec
                          JOIN GOM_E2BR3_C GC ON GC.STUDY_ID =  gec.master_id
                         where gec.MASTER_WF_ID = 401
                         and gc.master_id = gm.master_id
                         and gc.revision=gm.revision

                         and gec.master_title in   (
                            SELECT
                                regexp_substr('''
                         || child_char4000_2
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_2
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- child_char4000_2 (study filter)
            if child_char255_37 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from GOM_PROCESS_MASTER_X_PRODUCT  p
                   JOIN gom_process_master gpm ON P.GXP_master_id = GPM.master_id and gpm.revision = p.GXP_revision
                   JOIN GOM_E2BR3_C GC ON P.STUDY_ARM = GC.STUDY_ARM
                         WHERE
                         gc.master_id = gm.master_id
                         and gc.revision=gm.revision

                         and (select LV_CHARVAL1 FROM GOM_LV WHERE LV_REFID = 102573 and lv_numval1 = GC.STUDY_ARM) in   (
                            SELECT
                                regexp_substr('''
                         || child_char255_37
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_37
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if;

            if child_char255_4 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   ( SELECT
                            1
                        FROM
                             MAP_REPORTED_TERM M
                            JOIN MPD_PI MPI ON M.MPD_PI_ID = MPI.MPD_PI_ID
                            join mpd_mp_license   mpl on mpi.mpd_pi_id = mpl.mpd_pi_id
                            join gom_e2br3_g_k g on m.map_reported_term_id = g.map_reported_term_id
                            WHERE
                                 g.master_id = gm.master_id
                                and g.revision=gm.revision
                         and mpl.master_id in   (
                            SELECT
                                regexp_substr('''
                         || child_char255_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if;

            if child_char4000_6 is not null then
                v_sql := v_sql
                         || '  AND EXISTS (
               select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID

                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MPM ON MPM.MASTER_ID = MP.MASTER_ID AND MPM.REVISION = MP.REVISION AND MPM.CURRENT_REVISION = 1 AND MASTER_DEACTIVATED = 0
                JOIN mpd_mp_pp pp ON mp.mpd_mp_id = pp.mpd_mp_id
                JOIN mpd_mp_pp_ing ing ON ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                                JOIN gom_e2br3_g_k     gk ON m.map_reported_term_id = gk.map_reported_term_id
                            WHERE
--                                ing.nullified_date IS NULL
--                                AND ing.replaced_date IS NULL
                                 gk.master_id = gm.master_id
                                and gk.revision=gm.revision
                and
               ing.mpd_substance_id in
                (
                    SELECT
                        regexp_substr('''
                         || child_char4000_6
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level) substance_id
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_6
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                            )
            )';
            end if; --ending of child_char4000_6(Substance Filter)
            if child_char4000_8 is not null then
                v_sql := v_sql
                         || ' AND Exists(
                         SELECT 1
                    FROM
                         mpd_substance_group msg
                         JOIN GOM_PROCESS_MASTER GPM ON msg.master_id = GPM.master_id and msg.revision = gpm.revision
                         JOIN mpd_substance_group_substance msgs ON msgs.MPD_SUBSTANCE_GROUP_ID = msg.MPD_SUBSTANCE_GROUP_ID
                         JOIN mpd_substance     sub ON msgs.mpd_substance_id = sub.mpd_substance_id
                         JOIN mpd_sp_ing        sp_ing ON sub.mpd_substance_id = sp_ing.mpd_substance_id
                         JOIN mpd_sp            sp ON sp.mpd_sp_id = sp_ing.mpd_sp_id
                         JOIN mpd_sp_link_mp_pp msl ON sp.mpd_sp_id = msl.mpd_sp_id
                         JOIN mpd_mp_pp mmp    ON msl.MPD_MP_PP_ID = mmp.MPD_MP_PP_ID
                         JOIN mpd_mp mp  ON mmp.mpd_mp_id = mp.mpd_mp_id
    --                     JOIN mpd_sp_link_pi    l ON l.mpd_sp_id = sp.mpd_sp_id
                         JOIN mpd_pi_link_mp mplm ON mp.mpd_mp_id = mplm.mpd_mp_id
                         JOIN mpd_pi            pi ON pi.mpd_pi_id = mplm.mpd_pi_id
                         JOIN map_reported_term m ON pi.mpd_pi_id = m.mpd_pi_id
                         join gom_e2br3_g_k gk   on m.map_reported_term_id = gk.map_reported_term_id
                     where
                        sub.nullified_date IS NULL
                        AND sub.replaced_date IS NULL
                        and gpm.current_revision = 1
                        and gk.master_id = gm.master_id
                        and gk.revision=gm.revision
                        and msg.master_id in(
                        SELECT
                            regexp_substr('''
                         || child_char4000_8
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                                FROM
                                                    dual
                                                CONNECT BY
                                                    regexp_substr('''
                         || child_char4000_8
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                            )

                                  )  ';
            end if;

            if child_char4000_9 is not null then
                v_sql := v_sql
                         || ' AND Exists(select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MPM ON MPM.MASTER_ID = MP.MASTER_ID AND MPM.REVISION = MP.REVISION AND MPM.CURRENT_REVISION = 1 AND MASTER_DEACTIVATED = 0
                JOIN GOM_PROCESS_MASTER_LINKED_RECORDS X ON X.LINKED_MASTER_ID = MP.MASTER_ID
                JOIN GOM_PROCESS_MASTER PG ON PG.MASTER_ID = X.MASTER_ID AND PG.REVISION = X.REVISION
                AND PG.CURRENT_REVISION = 1 AND PG.MASTER_DEACTIVATED = 0
                JOIN GOM_E2BR3_G_K gk ON M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                where gk.master_id = gm.master_id
                and gk.revision=gm.revision
                and PG.MASTER_ID in  (
                            SELECT
                                regexp_substr('''
                         || child_char4000_9
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_9
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
              )  ';
            end if; -- ending of child_char4000_9 (product group filter)

            if child_char4000_3 is not null then
                v_sql := v_sql
                         || '
                    AND EXISTS(
                    SELECT  1 FROM GOM_E2BR3_G_K gk WHERE gk.master_id = gm.master_id and gk.revision=gm.revision AND GK.DRUG_NAME_OVERRIDE in  (
                            SELECT
                                regexp_substr('''
                         || child_char4000_3
                         || ''', '''
                         || '[^:]+ \([^)]+\)'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_3
                         || ''', '''
                         || '[^:]+ \([^)]+\)'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if; -- ending of CHILD_CHAR255_19 (drug name override)

            if
                child_char4000_1 is not null
                and child_char255_4 is null
            then
                v_sql := v_sql
                         || ' AND Exists( select 1 from MAP_REPORTED_TERM M
                             JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                             JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                             JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID--              left   join mpd_mp_license   mpl on MP.mpd_pi_id = mpl.mpd_pi_id
                             JOIN GOM_E2BR3_G_K gk ON M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                             WHERE gk.master_id = gm.master_id
                                            and gk.revision=gm.revision
                                             and mp.master_id in  (
                                                        SELECT
                                                            regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                                        FROM
                                                            dual
                                                        CONNECT BY
                                                            regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                                    )

                                union

                                select 1 from MAP_REPORTED_TERM M
                                    JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) AND PI.NAME_VARIATION_TYPE_ID in (194)
                                    JOIN GOM_E2BR3_G_K gk ON M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID      JOIN   MPD_MP_LICENSE L ON (PI.HALO_CODE = L.HALO_CODE)
                                    JOIN   GOM_PROCESS_MASTER GPM_LIC ON (GPM_LIC.MASTER_ID = l.MASTER_ID) AND (GPM_LIC.REVISION = l.REVISION) AND (GPM_LIC.CURRENT_REVISION = 1)
                                    JOIN   GOM_PROCESS_MASTER_LINKED_RECORDS X ON X.LINKED_MASTER_ID = L.MASTER_ID      JOIN   GOM_PROCESS_MASTER GPM_MP ON (X.MASTER_ID = GPM_MP.MASTER_ID) AND (X.REVISION = GPM_MP.REVISION) AND (GPM_MP.CURRENT_REVISION = 1)
                                    JOIN MPD_MP MP ON (GPM_MP.MASTER_ID = MP.MASTER_ID) AND (GPM_MP.REVISION = MP.REVISION)
                                    WHERE gk.master_id = gm.master_id
                                        and gk.revision=gm.revision
                                    and mp.master_id in  (
                                            SELECT
                                                regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                            FROM
                                                dual
                                            CONNECT BY
                                                regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                        )
                                          )';
            end if; -- ending of child_char4000_1(product filter)
------------------------------------Added for HLP 13255
            if child_char4000_4 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (select 1 from (
select distinct a.master_id, a.revision, 
TRIM(REGEXP_SUBSTR(ingredient_names, ''[^;]+'', 1, level)) AS split_value
from (
select gk1.master_id, gk1.revision, gk1.g_k_1, gk1.sort_order, gk1.whodrug_id, gk1.whodrug_version,
wcf.drug_name,wcf.product_type,wcf.atc_names, wcf.ingredient_names
from 
halo.gom_e2br3_g_k gk1 
JOIN   HALO.MAP_REPORTED_TERM gk ON gk1.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
join halo.whodd_c_full wcf on 
(gk.whodd_drug_code = wcf.drug_record_num and wcf.drug_code_l2 is null)
or (gk.whodd_drug_code = wcf.drug_code_l2 and wcf.drug_code_l3 is null)
or (gk.whodd_drug_code = wcf.drug_code_l3 and wcf.drug_code_l4 is null)
or (gk.whodd_drug_code = wcf.drug_code_l4 and wcf.drug_code_l5 is null)
or (gk.whodd_drug_code = wcf.drug_code_l5)
join halo.whodd_c_version wcv on wcv.whodd_c_version_id = wcf.whodd_c_version_id
and wcv.short_version = gk.whodd_version
where wcv.language_code =''EN''
)a
CONNECT BY REGEXP_SUBSTR(ingredient_names, ''[^;]+'', 1, level) IS NOT NULL
AND PRIOR SYS_GUID() IS NOT NULL
AND PRIOR ingredient_names = ingredient_names)b
where b.master_id = gm.master_id
and b.revision = gm.revision
and b.split_value in ( SELECT
                                regexp_substr('''
                         || child_char4000_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        ))';
            end if;
---------------------------------------------------
            if child_char255_22 = 'FALSE' then
        --updated as per HLP-10276
                v_sql := v_sql
                         || '
             AND NOT EXISTS
                   ( select 1 from GOM_E2BR3_G_K gk, GOM_LV glp
                         where glp.LV_REFID = 502
                         and gk.master_id = gm.master_id
                         and gk.revision=gm.revision
                         and nvl(gk.g_k_2_5,'''
                         || 'false'
                         || ''') =  glp.lv_charval1
--                       and UPPER(glp.lv_charval1) = '''
                         || child_char255_22
                         || '''
                         and UPPER(glp.lv_charval1) = ''TRUE''
                ) ';
            end if; -- ending of child_char255_22(Blinding)

            if child_char255_6 is not null then
                v_sql := v_sql
                         || 'and exists (
                 SELECT 1 FROM gom_e2br3_g_k_9_i gegk9i
                   JOIN gom_lv causality_source ON causality_source.lv_refid = 523
                                AND lv_numval2 = 1
                                AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
                   JOIN gom_lv  assesment ON assesment.lv_refid = 524
                          AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                            where
                            gegk9i.master_id=gm.master_id
                            And gegk9i.revision=gm.revision
--                            And  gegk9i.event_id=e2br3_e.id
--                            And gegk9i.product_id=gk.id
                            AND assesment.lv_charval1= '''
                         || child_char255_6
                         || '''
        )';
            end if; -- Ending for child_char255_6(Event Casuality Reported)
            if child_char255_8 is not null then
                v_sql := v_sql
                         || 'and exists (     SELECT
            1
        FROM
                 gom_e2br3_g_k_9_i gegk9i
            JOIN gom_lv        causality_source ON causality_source.lv_refid = 523
                                            AND lv_numval3 = 1
                                            AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
            JOIN gom_lv        assesment ON assesment.lv_refid = 524
                                     AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                                        where
                                        gegk9i.master_id=gm.master_id
                                        And gegk9i.revision=gm.revision
--                                        And  gegk9i.event_id= e2br3_e.id
--                                        And gegk9i.product_id=gk.id
                                        AND assesment.lv_charval1 = '''
                         || child_char255_8
                         || '''
        ) ';
            end if; -- Ending for child_char255_6(Event Casuality Determined)
            if child_char255_9 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (select 1 from
        (SELECT
            min(case when  nvl(causality_source.lv_numval2,0) = 1 and assesment.lv_charval1 = 1 then 1
               when nvl(causality_source.lv_numval3,0) =1 and assesment.lv_charval1 = 1 then 1
               else 2 end) as worst_causality
             FROM gom_e2br3_g_k_9_i gegk9i
            JOIN gom_lv   causality_source ON causality_source.lv_refid = 523
                                           AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
            JOIN gom_lv    assesment ON assesment.lv_refid = 524
                                           AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                                            where
                                            gegk9i.master_id=gm.master_id
                                            And gegk9i.revision=gm.revision)
--                                            And  gegk9i.event_id = e2br3_e.id
--                                            And gegk9i.product_id=gk.id)
                                            outer
                                            where
                                            outer.worst_causality = '''
                         || child_char255_9
                         || '''
                                            ) ';
            end if; -- Ending for child_char255_9(worst causality)

            if child_char255_10 is not null then
                v_sql := v_sql
                         || ' AND EXISTS(SELECT
                                1
                            FROM
                                gom_e2br3_g_k_9_i l
                            WHERE
                                    l.master_id = gm.master_id
                                AND l.revision = gm.revision
                                AND ( l.g_k_9_i_2_r_listedness = (SELECT LV_NUMVAL1 from gom_lv where lv_refid = 520 and UPPER(LV_CHARVAL1)=UPPER('''
                         || child_char255_10
                         || '''))
--                                      AND l.event_id = TO_NUMBER(e2br3_e.ID)
--                                      AND l.product_id = TO_NUMBER(gk.ID)
                                      )
         )';
            end if; ---Ending for child_char255_10(Listedness)

        -- ATC codes
            if child_char255_38 is not null then
                v_sql := v_sql
                         || ' AND EXISTS
                    (select 1 from MAP_REPORTED_TERM M

                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MM ON MM.MASTER_ID = MP.MASTER_ID AND MM.REVISION = MP.REVISION AND MM.CURRENT_REVISION = 1
                AND MM.MASTER_DEACTIVATED = 0
                JOIN MPD_MP_ATC ATC ON ATC.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_E2BR3_G_K gk ON M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                where
                INSTR(ATC.ATC_CODE, '''
                         || child_char255_38
                         || ''') > 0
                and gk.master_id = gm.master_id and gk.revision = gm.revision)';
            end if;

            if child_char255_39 is not null then
                v_sql := v_sql
                         || ' AND NOT EXISTS
                    (select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MM ON MM.MASTER_ID = MP.MASTER_ID AND MM.REVISION = MP.REVISION AND MM.CURRENT_REVISION = 1
                AND MM.MASTER_DEACTIVATED = 0
                JOIN MPD_MP_ATC ATC ON ATC.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_E2BR3_G_K gk ON M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                where
                 INSTR(ATC.ATC_CODE, '''
                         || child_char255_39
                         || ''') > 0
                 and gk.master_id = gm.master_id and gk.revision = gm.revision)';
            end if;

        -- End ATC codes

            if child_char255_5 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                        JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                        JOIN GOM_E2BR3_E e2br3_e ON c.meddra_llt_code = nvl(e2br3_e.E_I_2_1B, - 1)

                    WHERE
                            x.current_revision = 1
                        and  nvl(master_deactivated, 0) = 0
                        and e2br3_e.master_id = gm.master_id
                        and e2br3_e.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- Ending for child_char255_5 (MedDRA - Event)
            if child_char255_31 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN TERM_LEVEL_X_COLLECTION c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                                                      AND c.SELECTION_TYPE = ''I''
                        JOIN GOM_E2BR3_E_X_REFERENCES e2br3_e_x ON code = nvl(e2br3_e_x.REF_VALUE, - 1)

                    WHERE
                            x.current_revision = 1
                        AND nvl(master_deactivated, 0) = 0
                        and e2br3_e_x.master_id = gm.master_id
                        and e2br3_e_x.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                        UNION ALL
                        SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN TERM_LEVEL_X_COLLECTION c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                                                      AND c.SELECTION_TYPE = ''I''
--                        JOIN GOM_E2BR3_E_X_REFERENCES e2br3_e_x ON code = nvl(e2br3_e_x.REF_VALUE, - 1)
                        JOIN GOM_DEV_MFR_INV_CODE_CHOICE gdmfic on c.code = gdmfic.code_choice_value and code_choice_type_id in (6,7,8,9)
                        JOIN gom_dev_mfr_inv gdmi on gdmi.gom_dev_mfr_inv_id = gdmfic.GOM_DEV_MFR_INV_ID
                    WHERE
                            x.current_revision = 1
                        AND nvl(master_deactivated, 0) = 0
                        and gdmi.master_id = gm.master_id
                        and gdmi.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- Ending for CHILD_CHAR255_31 (IMDRF - Event)
            if
                child_char255_11 = 'TRUE'
                and child_char255_12 = 'TRUE'
                and child_char255_13 = 'TRUE'
                and child_char255_14 = 'TRUE'
                and child_char255_15 = 'TRUE'
                and child_char255_16 = 'TRUE'
                and child_char255_17 = 'TRUE'
            then
                null;
            elsif
                child_char255_11 = 'DNDL'
                and child_char255_12 = 'DNDL'
                and child_char255_13 = 'DNDL'
                and child_char255_14 = 'DNDL'
                and child_char255_15 = 'DNDL'
                and child_char255_16 = 'DNDL'
                and child_char255_17 = 'TRUE'
            then
                v_sql := v_sql || ' AND EXISTS
                    ( select 1 from VIEW_GOM_E2BR3_H e2br3_h
                     where   e2br3_h.master_id = gm.master_id
                     and e2br3_h.revision = gm.revision
                     and UPPER(e2br3_h.case_ser_calculated)= UPPER(''Non-serious'')
            ) ';
            else
                v_sql := v_sql || ' AND EXISTS
                    ( select 1 from gom_e2br3_e e2br3_e
                     where   e2br3_e.master_id = gm.master_id
                     and e2br3_e.revision = gm.revision
                     and ( ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2a) = '''
                         || child_char255_11
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2b) = '''
                         || child_char255_12
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2c) = '''
                         || child_char255_13
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2d) = '''
                         || child_char255_14
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2e) = '''
                         || child_char255_15
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2f) = '''
                         || child_char255_16
                         || ''' OR ';
                v_sql := rtrim(v_sql, 'OR ');
                v_sql := v_sql
                         || '
                    or CASE
                        WHEN upper(e2br3_e.e_i_3_2a) = '
                         || '''TRUE'''
                         || '
                             OR upper(e2br3_e.e_i_3_2b) = '
                         || '''TRUE'''
                         || '
                             OR upper(e2br3_e.e_i_3_2c) = '
                         || '''TRUE'''
                         || '
                             OR upper(e2br3_e.e_i_3_2d) = '
                         || '''TRUE'''
                         || '
                             OR upper(e2br3_e.e_i_3_2e) = '
                         || '''TRUE'''
                         || '
                             OR upper(e2br3_e.e_i_3_2f) = '
                         || '''TRUE'''
                         || ' THEN
                              '
                         || '''FALSE'''
                         || '
                          ELSE
                             '
                         || '''TRUE'''
                         || '
                    END    = '''
                         || child_char255_17
                         || '''
                            )
            ) ';

            end if; -- ending for CHILD_CHAR255_11 to 17

            if child_char255_18 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (SELECT 1 FROM GOM_EVENT_LISTEDNESS l, gom_e2br3_e e2br3_e
                    where l.master_id = e2br3_e.master_id
                    and l.revision= e2br3_e.revision
                    and e2br3_e.master_id = gm.master_id
                    and e2br3_e.revision= gm.revision
                    and UPPER(l.DATASHEET_NAME) IN(SELECT
                                regexp_substr('''
                         || upper(child_char255_18)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || upper(child_char255_18)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
            )';
            end if;-- ending for CHILD_CHAR255_18

            if child_char255_7 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (  SELECT
                        1
                    FROM gom_process_master x

                    JOIN meddra_x_collection c ON c.collection_id = x.master_id
                            AND c.collection_revision = x.revision
                    JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                    JOIN GOM_E2BR3_d_7_1_r e2br3_d7 ON c.meddra_llt_code = nvl(e2br3_d7.D_7_1_R_1B, - 1)
                    WHERE
                        x.current_revision = 1
                        and  nvl(master_deactivated, 0) = 0
                        and e2br3_d7.master_id = gm.master_id
                        and e2br3_d7.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_7
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL

                        )
                    )';
            end if;-- Ending for child_char255_7 (MedDRA query - Med history)
            if child_char255_23 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                  (     SELECT
                                1
                            FROM gom_process_master x

                            JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                    AND c.collection_revision = x.revision
                            JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                                    AND tc.SELECTION_TYPE = ''I''
                            JOIN GOM_E2BR3_d_9_2_r e2br3_d9 ON c.meddra_llt_code = nvl(e2br3_d9.D_9_2_R_1B, - 1)
                            WHERE
                                x.current_revision = 1
                               and  nvl(master_deactivated, 0) = 0
                                and e2br3_d9.master_id = gm.master_id
                            and e2br3_d9.revision = gm.revision

                            AND x.master_id IN (
                                SELECT
                                    regexp_substr('''
                         || child_char255_23
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                                FROM
                                    dual
                                CONNECT BY
                                    regexp_substr('''
                         || child_char255_23
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                            )
                ) ';
            end if; --End of child_char255_23
            if child_char255_24 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (  SELECT
                        1
                    FROM gom_process_master x

                    JOIN meddra_x_collection c ON c.collection_id = x.master_id
                            AND c.collection_revision = x.revision
                    JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                    JOIN GOM_E2BR3_d_9_4_r e2br3_d9r ON c.meddra_llt_code = nvl(e2br3_d9r.D_9_4_R_1B, - 1)
                    WHERE
                        x.current_revision = 1
                       and nvl(master_deactivated, 0) = 0
                        and e2br3_d9r.master_id = gm.master_id
                        and e2br3_d9r.revision = gm.revision
                        AND x.master_id IN (
                         SELECT
                            regexp_substr('''
                         || child_char255_24
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                        FROM
                            dual
                        CONNECT BY
                            regexp_substr('''
                         || child_char255_24
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                    )
                ) ';
            end if; --End of child_char255_24
            if child_char255_30 is not null then -- pateint sex --d_2_3
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_e2br3_e gee
                         where   gee.master_id = gm.master_id
                         and gee.revision = gm.revision
                         and UPPER(gee.DEV_INCIDENT_CLASSIFICATION) IN
                         (
                         SELECT
                            regexp_substr('''
                         || upper(child_char255_30)
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                        FROM
                            dual
                        CONNECT BY
                            regexp_substr('''
                         || upper(child_char255_30)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                    )
                ) ';
            end if;

            if child_char255_28 in ( '1', '2', '3', '4', '5',
                                     '6', '7', '8', '9', 'UNK',
                                     'NI', 'ASKU', 'NASK', 'MSK' --Added for HLP 12005
                                      ) then -- pateint sex --d_2_3
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_e2br3_d ged
                         where   ged.master_id = gm.master_id
                         and ged.revision = gm.revision
                         and ged.d_5 ='''
                         || child_char255_28
                         || '''
                ) ';
            end if; --End of child_char255_28
            if child_char255_29 in ( '0', '1', '2', '3', '4',
                                     '5', '6' ) then -- d_2_3 Patient age group
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_e2br3_d ged
                         where   ged.master_id = gm.master_id
                         and ged.revision = gm.revision
                          AND   ged.D_2_3 = '''
                         || child_char255_29
                         || '''
                ) ';
            end if; --End of child_char255_29
        --if child_date_1 is not null then
        --    v_sql := v_sql ||
        --        '
        --AND (
        --        select 1 from gom_e2br3_c gec
        --                 where   gec.master_id = gm.master_id
        --                 and gec.revision = gm.revision
        --                 and TO_DATE(substr(gec.c_1_4, 1, 8),''YYYYMMDD'')>= ('''||child_date_1||''')
        --)
        --        ';
        --end if ; --End of child_date_1(Period Start Date)
        --if child_date_2 is not null then
        --    v_sql := v_sql ||
        --        '
        --AND (
        --        select 1 from gom_e2br3_c gec
        --                 where   gec.master_id = gm.master_id
        --                 and gec.revision = gm.revision
        --                 and TO_DATE(substr(gec.c_1_5, 1, 8),''YYYYMMDD'')>= ('''||child_date_2||''')
        --)
        --        ';
        --end if ; --End of child_date_2(Period End Date)
            if child_char255_36 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (
                   SELECT 1
                   FROM gom_e2br3_c_2_r gecr , gom_e2br3_e gee
                       where  gecr.master_id = gm.master_id
                        AND gecr.revision = gm.revision
                        AND gee.master_id = gm.master_id
                        AND gee.revision = gm.revision
                        AND ( gecr.c_2_r_3 in  (
                           SELECT regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) AS country
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                       OR gee.e_i_9 in (
                       SELECT regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) AS country
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                   )
               )
            ';
            end if; -- ending for CHILD_CHAR255_36(case country)
            if child_char4000_10 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (
                   SELECT 1
                   FROM gom_process_master gme
                   WHERE gme.master_id =  gm.master_id
                   and gme.revision=gm.revision
                   AND gm.master_id IN
                   (
                           SELECT regexp_substr('''
                         || child_char4000_10
                         || ''', ''[^:]+'', 1, level)
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char4000_10
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                   )
            ';
            end if; -- ending for CHILD_CHAR4000_10(list of case numbers)
        end if;
    elsif input_param = 1 then
        if flt_flg = 1 then
            v_sql := '
        SELECT
        obj_report_criteria_list(gm.master_id, gm.revision,gk.id,e2br3_e.id)
        FROM
        gom_process_master gm
        join GOM_E2BR3_G_K gk on gm.master_id = gk.master_id
                                           and gm.revision = gk.revision
                                            AND g_k_1 IN (1,4,3,2)
        join gom_e2br3_e e2br3_e  on  e2br3_e.master_id = gm.master_id
                                     AND e2br3_e.revision = gm.revision
        WHERE gm.master_wf_id in (901) ';

--        nvl(gm.master_deactivated, 0) = 0';
            if child_num_2 = 0 then -- active only
                v_sql := v_sql || ' and nvl(gm.master_deactivated, 0) = 0';
            elsif child_num_2 = 1 then -- inactive only
                v_sql := v_sql || ' and gm.master_deactivated = 1';
            end if; -- ending for child_num_2(nullified record)

            if child_num_21 = 1 then -- Completed only
                v_sql := v_sql || ' and nvl(gm.master_workflow_complete, 0) = 1 ';
            elsif child_num_21 = 2 then -- Current only
                v_sql := v_sql || ' and gm.current_revision = 1 ';
            end if; -- ending for child_num_21(Record State)

            if nvl(child_num_20, 0) != 1 then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND not exists
            (
            SELECT
               1
            FROM
                gom_process_master_x_keywords x
            WHERE
                x.master_id = gm.master_id
                AND x.context =  '
                         || '''CLASSIFICATION'''
                         || '
                AND x.keyword =  '
                         || '''Non-valid'''
                         || '
        ) ';
            end if; -- Include invalid cases()
            if child_char4000_5 is not null then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND  exists
                 (
            SELECT
                1
            FROM
                gom_process_master_x_keywords x
            WHERE
                    x.master_id = gm.master_id
                AND ( x.context = '
                         || '''CLASSIFICATION'''
                         || '
                      OR x.context = '
                         || '''TAG'''
                         || ')
                AND x.keyword IN  (
                    SELECT
                        regexp_substr('''
                         || child_char4000_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                )
        ) ';
            end if; -- Include invalid cases(Keywords to include)
            if child_char4000_7 is not null then
                    -- Case is not invalid
                v_sql := v_sql
                         || ' AND  not exists
         (
            SELECT
                1
            FROM
                gom_process_master_x_keywords x
            WHERE
                    x.master_id = gm.master_id
                AND ( x.context = '
                         || '''CLASSIFICATION'''
                         || '
                      OR x.context = '
                         || '''TAG'''
                         || ')
                AND x.keyword IN  (
                    SELECT
                        regexp_substr('''
                         || child_char4000_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                )
        ) ';
            end if; -- Exclude invalid cases(Key words to exclude)
            if child_num_30 = 0 then
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            WHERE           substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                            and substr(gec.c_1_4, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
                WHERE       substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''

                            and substr(gec.c_1_4, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                            and substr(gec.c_1_4, 1, 8) >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                end if;
            elsif child_num_30 = 2 then
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--                gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--                join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--                '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
                WHERE
                                 substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                                and substr(gec.c_1_5, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec
--            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
--            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            WHERE
                              substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                             and substr(gec.c_1_5, 1, 8) <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                             and  substr(gec.c_1_5, 1, 8) >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                end if;
            elsif child_num_30 = 1 then ---Completion date
                if
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT max ( gi.process_record_revision ) FROM gom_wf_task_instance gi
--                           join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
--                            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
            join gom_wf_task_instance gi on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision
                           WHERE
                            gi.wf_task_instance_completed = 1
                           and gi.wf_task_instance_wfcomplete = 1
                           and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                elsif
                    child_date_1 is not null
                    and child_date_2 is not null
                    and child_date_3 is not null
                then
                    v_sql := v_sql
                             || '
--        AND (
--            gm.revision = (SELECT xmax ( gi.process_record_revision ) FROM gom_wf_task_instance gi
--                            join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
--                            '
                             || v_recordstatecond
                             || '
AND EXISTS
         (
         select 1 from gom_e2br3_c gec
          join gom_process_master mas
              on mas.master_id = gec.master_id
              and mas.revision = gec.revision
              and mas.master_id = gm.master_id
              join gom_wf_task_instance gi  -- changed by utkarsh
            on mas.master_id = gi.wf_task_processrecordid
            and mas.revision = gi.process_record_revision
                           WHERE
                           -- gi.wf_task_processrecordid = gm.master_id
                            gi.wf_task_instance_completed = 1
                           AND gi.wf_task_instance_wfcomplete = 1
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') >=  '''
                             || to_char(child_date_1, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') <=  '''
                             || to_char(child_date_2, 'YYYYMMDD')
                             || '''
                           and to_char(gi.wf_task_instance_completedtime, '
                             || '''YYYYMMDD'''
                             || ') >=  '''
                             || to_char(child_date_3, 'YYYYMMDD')
                             || '''';

                    if child_num_21 = 1 then -- Completed only
                        v_sql := v_sql || ' and nvl(mas.master_workflow_complete, 0) = 1 ';
                    elsif child_num_21 = 2 then -- Current only
                        v_sql := v_sql || ' and mas.current_revision = 1 ';
                    end if;

                    v_sql := v_sql || ')
--            )
--          )
        ';
                end if;
            end if; --ending  CHILD_NUM_30
            if child_char255_20 is not null then
                v_sql := v_sql
                         || '
             AND EXISTS
                   ( select 1 from GOM_LV glp
                         where glp.LV_REFID = 514
                         and gk.G_K_1 =  glp.LV_NUMVAL1

                         and glp.LV_CHARVAL1 in  (
                            SELECT
                                regexp_substr('''
                         || child_char255_20
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_20
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if; -- ending for CHILD_CHAR255_20
--            IF child_char255_21 IS NOT NULL THEN
--                v_sql := v_sql
--                         || '
--            AND (gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec, GOM_LV GL
--                        WHERE gec.master_id = gm.master_id
--                        AND GL.LV_REFID = 500 AND GL.LV_NUMVAL1 =gec.C_1_3
--                        and GL.LV_CHARVAL1 in
--                        (SELECT
--                                regexp_substr('''
--                         || child_char255_21
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level)
--                            FROM dual
--                            CONNECT BY
--                                regexp_substr('''
--                         || child_char255_21
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level) IS NOT NULL
--                        )
--                        )
--              )';
--            END IF; -- ending for child_char255_21(Case types)
            if child_char255_21 is not null then
                v_sql := v_sql
                         || '
                    AND EXISTS (SELECT 1 FROM gom_e2br3_c gec, GOM_LV GL
                                WHERE gec.master_id = gm.master_id
                                and gec.revision = gm.revision
                                AND GL.LV_REFID = 500 AND GL.LV_NUMVAL1 =gec.C_1_3
                                and GL.LV_CHARVAL1 in
                                (SELECT
                                        regexp_substr('''
                         || child_char255_21
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                    FROM dual
                                    CONNECT BY
                                        regexp_substr('''
                         || child_char255_21
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                )
                                )
                      ';
            end if; -- ending for child_char255_21(Case types)
--            IF child_char255_35 IS NOT NULL THEN
--                v_sql := v_sql
--                         || '
--            AND (gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec, GOM_LV GL
--                        WHERE gec.master_id = gm.master_id
--                        AND GL.LV_REFID = 506 AND GL.LV_NUMVAL1 =gec.C_5_4
--                         and  replace(GL.LV_CHARVAL1,'''''''',''"'') in
--                        (SELECT
--                                regexp_substr('''
--                         || child_char255_35
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level)
--                            FROM dual
--                            CONNECT BY
--                                regexp_substr('''
--                         || child_char255_35
--                         || ''', '''
--                         || '[^:]+'
--                         || ''', 1, level) IS NOT NULL
--                        )
--                        )
--              )';
--            END IF; -- ending for CHILD_CHAR255_35(study case types)
            if child_char255_35 is not null then
                v_sql := v_sql
                         || '
                 AND EXISTS(SELECT 1 FROM gom_e2br3_c gec, GOM_LV GL
                        WHERE gec.master_id = gm.master_id
                        and gec.revision = gm.revision
                        AND GL.LV_REFID = 506 AND GL.LV_NUMVAL1 =gec.C_5_4
                         and  replace(GL.LV_CHARVAL1,'''''''',''"'') in
                        (SELECT
                                regexp_substr('''
                         || child_char255_35
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_35
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                        )
              ';
            end if; --ending for CHILD_CHAR255_35(study case types)
            if child_char4000_2 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_process_master  gec
						JOIN GOM_E2BR3_C GC ON GC.STUDY_ID =  gec.master_id
                         where gec.MASTER_WF_ID = 401
                         and gc.master_id = gm.master_id
                         and gc.revision=gm.revision

                         and gec.master_title in   (
                            SELECT
                                regexp_substr('''
                         || child_char4000_2
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_2
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- child_char4000_2 (study filter)
            if child_char255_37 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from GOM_PROCESS_MASTER_X_PRODUCT  p
                   JOIN gom_process_master gpm ON P.GXP_master_id = GPM.master_id and gpm.revision = p.GXP_revision
                   JOIN GOM_E2BR3_C GC ON P.STUDY_ARM = GC.STUDY_ARM
                         WHERE
                         gc.master_id = gm.master_id
                         and gc.revision=gm.revision

                         and (select LV_CHARVAL1 FROM GOM_LV WHERE LV_REFID = 102573 and lv_numval1 = GC.STUDY_ARM) in   (
                            SELECT
                                regexp_substr('''
                         || child_char255_37
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_37
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if;

            if child_char255_4 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                   (  SELECT
                            1
                        FROM
                             MAP_REPORTED_TERM M
                            JOIN MPD_PI MPI ON M.MPD_PI_ID = MPI.MPD_PI_ID
                            join mpd_mp_license   mpl on mpi.mpd_pi_id = mpl.mpd_pi_id
                           WHERE m.map_reported_term_id = gk.map_reported_term_id
                         and mpl.master_id in   (
                            SELECT
                                regexp_substr('''
                         || child_char255_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if;

            if child_char4000_6 is not null then
                v_sql := v_sql
                         || '  AND EXISTS (
               select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID

                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MPM ON MPM.MASTER_ID = MP.MASTER_ID AND MPM.REVISION = MP.REVISION AND MPM.CURRENT_REVISION = 1 AND MASTER_DEACTIVATED = 0
                JOIN mpd_mp_pp pp ON mp.mpd_mp_id = pp.mpd_mp_id
                JOIN mpd_mp_pp_ing ing ON ing.mpd_mp_pp_id = pp.mpd_mp_pp_id
                where
                M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                AND

               ing.mpd_substance_id in
                (
                    SELECT
                        regexp_substr('''
                         || child_char4000_6
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level) substance_id
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                         || child_char4000_6
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                            )
            )';
            end if; --ending of child_char4000_6(Substance Filter)
            if child_char4000_8 is not null then
                v_sql := v_sql
                         || ' AND Exists(
                         SELECT 1
                        FROM
                         mpd_substance_group msg
                         JOIN GOM_PROCESS_MASTER GPM ON msg.master_id = GPM.master_id and msg.revision = gpm.revision
                         JOIN mpd_substance_group_substance msgs ON msgs.MPD_SUBSTANCE_GROUP_ID = msg.MPD_SUBSTANCE_GROUP_ID
                         JOIN mpd_substance     sub ON msgs.mpd_substance_id = sub.mpd_substance_id
                         JOIN mpd_sp_ing        sp_ing ON sub.mpd_substance_id = sp_ing.mpd_substance_id
                         JOIN mpd_sp            sp ON sp.mpd_sp_id = sp_ing.mpd_sp_id
                         JOIN mpd_sp_link_mp_pp msl ON sp.mpd_sp_id = msl.mpd_sp_id
                         JOIN mpd_mp_pp mmp    ON msl.MPD_MP_PP_ID = mmp.MPD_MP_PP_ID
                         JOIN mpd_mp mp  ON mmp.mpd_mp_id = mp.mpd_mp_id
    --                     JOIN mpd_sp_link_pi    l ON l.mpd_sp_id = sp.mpd_sp_id
                         JOIN mpd_pi_link_mp mplm ON mp.mpd_mp_id = mplm.mpd_mp_id
                         JOIN mpd_pi            pi ON pi.mpd_pi_id = mplm.mpd_pi_id
                         JOIN map_reported_term m ON pi.mpd_pi_id = m.mpd_pi_id
                     where
                        sub.nullified_date IS NULL
                        AND sub.replaced_date IS NULL
                        and gpm.current_revision = 1
                       and m.map_reported_term_id = gk.map_reported_term_id
                     and
                        sub.nullified_date IS NULL
                        AND sub.replaced_date IS NULL

                     AND msg.master_id in(
                                    SELECT
                                        regexp_substr('''
                         || child_char4000_8
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                    FROM
                                        dual
                                    CONNECT BY
                                        regexp_substr('''
                         || child_char4000_8
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                )

                      )  ';
            end if;

            if child_char4000_9 is not null then
                v_sql := v_sql
                         || ' AND Exists(select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MPM ON MPM.MASTER_ID = MP.MASTER_ID AND MPM.REVISION = MP.REVISION AND MPM.CURRENT_REVISION = 1 AND MASTER_DEACTIVATED = 0
                JOIN GOM_PROCESS_MASTER_LINKED_RECORDS X ON X.LINKED_MASTER_ID = MP.MASTER_ID
                JOIN GOM_PROCESS_MASTER PG ON PG.MASTER_ID = X.MASTER_ID AND PG.REVISION = X.REVISION
                AND PG.CURRENT_REVISION = 1 AND PG.MASTER_DEACTIVATED = 0
                where M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID

                and PG.MASTER_ID in  (
                            SELECT
                                regexp_substr('''
                         || child_char4000_9
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_9
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
              )  ';
            end if; -- ending of child_char4000_9 (product group filter)
---------------HLP 12090------
            if child_char4000_3 is not null then
                v_sql := v_sql
                         || '
             AND EXISTS(
                    SELECT  1 FROM GOM_E2BR3_G_K gk 
                    WHERE gk.master_id = gm.master_id 
                    and gk.revision=gm.revision 
                    and gk1.id = gk.id
                    AND GK.DRUG_NAME_OVERRIDE in  (
                            SELECT
                                regexp_substr('''
                         || child_char4000_3
                         || ''', '''
                         || '[^:]+ \([^)]+\)'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_3
                         || ''', '''
                         || '[^:]+ \([^)]+\)'
                         || ''', 1, level) IS NOT NULL
                        )
                )';
            end if; -- ending of CHILD_CHAR255_19 (drug name override)

            if
                child_char4000_1 is not null
                and child_char255_4 is null
            then
                v_sql := v_sql
                         || ' AND Exists( select 1 from MAP_REPORTED_TERM M
                             JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
                             JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                             JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID--              left   join mpd_mp_license   mpl on MP.mpd_pi_id = mpl.mpd_pi_id
                             WHERE M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
                                             and mp.master_id in  (
                                                        SELECT
                                                            regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                                        FROM
                                                            dual
                                                        CONNECT BY
                                                            regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                                    )

                                union

                                select 1 from MAP_REPORTED_TERM M
                                    JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) AND PI.NAME_VARIATION_TYPE_ID in (194)
                                    JOIN   MPD_MP_LICENSE L ON (PI.HALO_CODE = L.HALO_CODE)
                                    JOIN   GOM_PROCESS_MASTER GPM_LIC ON (GPM_LIC.MASTER_ID = l.MASTER_ID) AND (GPM_LIC.REVISION = l.REVISION) AND (GPM_LIC.CURRENT_REVISION = 1)
                                    JOIN   GOM_PROCESS_MASTER_LINKED_RECORDS X ON X.LINKED_MASTER_ID = L.MASTER_ID      JOIN   GOM_PROCESS_MASTER GPM_MP ON (X.MASTER_ID = GPM_MP.MASTER_ID) AND (X.REVISION = GPM_MP.REVISION) AND (GPM_MP.CURRENT_REVISION = 1)
                                    JOIN MPD_MP MP ON (GPM_MP.MASTER_ID = MP.MASTER_ID) AND (GPM_MP.REVISION = MP.REVISION)
                                    WHERE M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID

                                    and mp.master_id in  (
                                            SELECT
                                                regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                                            FROM
                                                dual
                                            CONNECT BY
                                                regexp_substr('''
                         || child_char4000_1
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                                        )
                                          )';
            end if; -- ending of child_char4000_1(product filter)
            -------------------
            ------------------------------------Added for HLP 13255
            if child_char4000_4 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (select 1 from (
select distinct a.master_id, a.revision, a.id,
TRIM(REGEXP_SUBSTR(ingredient_names, ''[^;]+'', 1, level)) AS split_value
from (
select gk1.master_id, gk1.revision, gk1.g_k_1, gk1.id, gk1.sort_order, gk1.whodrug_id, gk1.whodrug_version,
wcf.drug_name,wcf.product_type,wcf.atc_names, wcf.ingredient_names
from 
halo.gom_e2br3_g_k gk1 
JOIN   HALO.MAP_REPORTED_TERM gk ON gk1.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
join halo.whodd_c_full wcf on 
(gk.whodd_drug_code = wcf.drug_record_num and wcf.drug_code_l2 is null)
or (gk.whodd_drug_code = wcf.drug_code_l2 and wcf.drug_code_l3 is null)
or (gk.whodd_drug_code = wcf.drug_code_l3 and wcf.drug_code_l4 is null)
or (gk.whodd_drug_code = wcf.drug_code_l4 and wcf.drug_code_l5 is null)
or (gk.whodd_drug_code = wcf.drug_code_l5)
join halo.whodd_c_version wcv on wcv.whodd_c_version_id = wcf.whodd_c_version_id
and wcv.short_version = gk.whodd_version
where wcv.language_code =''EN''
)a
CONNECT BY REGEXP_SUBSTR(ingredient_names, ''[^;]+'', 1, level) IS NOT NULL
AND PRIOR SYS_GUID() IS NOT NULL
AND PRIOR ingredient_names = ingredient_names)b
where b.master_id = gm.master_id
and b.revision = gm.revision
And b.id=gk.id
and b.split_value in ( SELECT
                                regexp_substr('''
                         || child_char4000_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char4000_4
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        ))';
            end if;
---------------------------------------------------
            --------------------
            if child_char255_22 = 'FALSE' then
        --updated as per HLP-10276
                v_sql := v_sql
                         || '
             AND NOT EXISTS
                   ( select 1 from GOM_LV glp
                         where glp.LV_REFID = 502
                         and nvl(gk.g_k_2_5,'''
                         || 'false'
                         || ''') =  glp.lv_charval1
--                         and UPPER(glp.lv_charval1) = '''
                         || child_char255_22
                         || '''
                         and UPPER(glp.lv_charval1) = ''TRUE''
                ) ';
            end if; -- ending of child_char255_22(Blinding)
            if child_char255_6 is not null then
                v_sql := v_sql
                         || 'and exists (
                 SELECT 1 FROM gom_e2br3_g_k_9_i gegk9i
                   JOIN gom_lv causality_source ON causality_source.lv_refid = 523
                                AND lv_numval2 = 1
                                AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
                   JOIN gom_lv  assesment ON assesment.lv_refid = 524
                          AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                            where
                            gegk9i.master_id=gm.master_id
                            And gegk9i.revision=gm.revision
                            And  gegk9i.event_id=e2br3_e.id
                            And gegk9i.product_id=gk.id
                            AND assesment.lv_charval1= '''
                         || child_char255_6
                         || '''
        )';
            end if; -- Ending for child_char255_6(Event Casuality Reported)
            if child_char255_8 is not null then
                v_sql := v_sql
                         || 'and exists (     SELECT
            1
        FROM
                 gom_e2br3_g_k_9_i gegk9i
            JOIN gom_lv        causality_source ON causality_source.lv_refid = 523
                                            AND lv_numval3 = 1
                                            AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
            JOIN gom_lv        assesment ON assesment.lv_refid = 524
                                     AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                                        where
                                        gegk9i.master_id=gm.master_id
                                        And gegk9i.revision=gm.revision
                                        And  gegk9i.event_id= e2br3_e.id
                                        And gegk9i.product_id=gk.id
                                        AND assesment.lv_charval1 = '''
                         || child_char255_8
                         || '''
        ) ';
            end if; -- Ending for child_char255_6(Event Casuality Determined)
            if child_char255_9 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (select 1 from
        (SELECT
            min(case when  nvl(causality_source.lv_numval2,0) = 1 and assesment.lv_charval1 = 1 then 1
               when nvl(causality_source.lv_numval3,0) =1 and assesment.lv_charval1 = 1 then 1
               else 2 end) as worst_causality
             FROM gom_e2br3_g_k_9_i gegk9i
            JOIN gom_lv   causality_source ON causality_source.lv_refid = 523
                                           AND causality_source.lv_charval2 = gegk9i.g_k_9_i_2_r_1
            JOIN gom_lv    assesment ON assesment.lv_refid = 524
                                           AND assesment.lv_charval2 = gegk9i.g_k_9_i_2_r_3
                                            where
                                            gegk9i.master_id=gm.master_id
                                            And gegk9i.revision=gm.revision
                                            And  gegk9i.event_id = e2br3_e.id
                                            And gegk9i.product_id=gk.id) outer

                                            where
                                            outer.worst_causality = '''
                         || child_char255_9
                         || '''
                                            ) ';
            end if; -- Ending for child_char255_9(worst causality)

            if child_char255_10 is not null then
                v_sql := v_sql
                         || ' AND EXISTS(SELECT
                                1
                            FROM
                                gom_e2br3_g_k_9_i l
                            WHERE
                                    l.master_id = gm.master_id
                                AND l.revision = gm.revision
                                AND ( l.g_k_9_i_2_r_listedness = (SELECT LV_NUMVAL1 from gom_lv where lv_refid = 520 and UPPER(LV_CHARVAL1)=UPPER('''
                         || child_char255_10
                         || '''))
                                      AND l.event_id = TO_NUMBER(e2br3_e.ID)
                                      AND l.product_id = TO_NUMBER(gk.ID) )
         )';
            end if; ---Ending for child_char255_10(Listedness)

        -- ATC codes
            if child_char255_38 is not null then
                v_sql := v_sql
                         || ' AND EXISTS
                    (select 1 from MAP_REPORTED_TERM M

                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MM ON MM.MASTER_ID = MP.MASTER_ID AND MM.REVISION = MP.REVISION AND MM.CURRENT_REVISION = 1
                AND MM.MASTER_DEACTIVATED = 0
                JOIN MPD_MP_ATC ATC ON ATC.MPD_MP_ID = MP.MPD_MP_ID

                where
                INSTR(ATC.ATC_CODE, '''
                         || child_char255_38
                         || ''') > 0
                and M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID)';
            end if;

            if child_char255_39 is not null then
                v_sql := v_sql
                         || ' AND NOT EXISTS
                    (select 1 from MAP_REPORTED_TERM M
                JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL)
                JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID
                JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
                JOIN GOM_PROCESS_MASTER MM ON MM.MASTER_ID = MP.MASTER_ID AND MM.REVISION = MP.REVISION AND MM.CURRENT_REVISION = 1
                AND MM.MASTER_DEACTIVATED = 0
                JOIN MPD_MP_ATC ATC ON ATC.MPD_MP_ID = MP.MPD_MP_ID

                where
                 INSTR(ATC.ATC_CODE, '''
                         || child_char255_39
                         || ''') > 0
                 and M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID)';
            end if;

        -- End ATC codes

            if child_char255_5 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                        JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                    WHERE
                            x.current_revision = 1
                        and  nvl(master_deactivated, 0) = 0
                        AND c.meddra_llt_code = nvl(e2br3_e.E_I_2_1B, - 1)
                        and e2br3_e.master_id = gm.master_id
                        and e2br3_e.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_5
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- Ending for child_char255_5 (MedDRA - Event)
            if child_char255_31 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN TERM_LEVEL_X_COLLECTION c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                                                      AND c.SELECTION_TYPE = ''I''
                        JOIN GOM_E2BR3_E_X_REFERENCES e2br3_e_x ON code = nvl(e2br3_e_x.REF_VALUE, - 1)

                    WHERE
                            x.current_revision = 1
                        AND nvl(master_deactivated, 0) = 0
                        and e2br3_e_x.master_id = gm.master_id
                        and e2br3_e_x.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                        UNION ALL
                        SELECT
                        1
                    FROM
                             gom_process_master x
                        JOIN TERM_LEVEL_X_COLLECTION c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                                                      AND c.SELECTION_TYPE = ''I''
--                        JOIN GOM_E2BR3_E_X_REFERENCES e2br3_e_x ON code = nvl(e2br3_e_x.REF_VALUE, - 1)
                        JOIN GOM_DEV_MFR_INV_CODE_CHOICE gdmfic on c.code = gdmfic.code_choice_value and code_choice_type_id in (6,7,8,9)
                        JOIN gom_dev_mfr_inv gdmi on gdmi.gom_dev_mfr_inv_id = gdmfic.GOM_DEV_MFR_INV_ID
                    WHERE
                            x.current_revision = 1
                        AND nvl(master_deactivated, 0) = 0
                        and gdmi.master_id = gm.master_id
                        and gdmi.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_31
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
                ) ';
            end if; -- Ending for CHILD_CHAR255_31 (IMDRF - Event)
            if
                child_char255_11 = 'TRUE'
                and child_char255_12 = 'TRUE'
                and child_char255_13 = 'TRUE'
                and child_char255_14 = 'TRUE'
                and child_char255_15 = 'TRUE'
                and child_char255_16 = 'TRUE'
                and child_char255_17 = 'TRUE'
            then
                null;
            else
                v_sql := v_sql || '  AND ( ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2a) = '''
                         || child_char255_11
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2b) = '''
                         || child_char255_12
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2c) = '''
                         || child_char255_13
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2d) = '''
                         || child_char255_14
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2e) = '''
                         || child_char255_15
                         || ''' OR ';
                v_sql := v_sql
                         || 'upper(e2br3_e.e_i_3_2f) = '''
                         || child_char255_16
                         || ''' OR ';
                v_sql := rtrim(v_sql, 'OR ');
                v_sql := v_sql
                         || '
                            or CASE
                                WHEN upper(e2br3_e.e_i_3_2a) = '
                         || '''TRUE'''
                         || '
                                     OR upper(e2br3_e.e_i_3_2b) = '
                         || '''TRUE'''
                         || '
                                     OR upper(e2br3_e.e_i_3_2c) = '
                         || '''TRUE'''
                         || '
                                     OR upper(e2br3_e.e_i_3_2d) = '
                         || '''TRUE'''
                         || '
                                     OR upper(e2br3_e.e_i_3_2e) = '
                         || '''TRUE'''
                         || '
                                     OR upper(e2br3_e.e_i_3_2f) = '
                         || '''TRUE'''
                         || ' THEN
                                      '
                         || '''FALSE'''
                         || '
                                  ELSE
                                     '
                         || '''TRUE'''
                         || '
                            END    = '''
                         || child_char255_17
                         || '''
                            )
             ';

            end if; -- ending for CHILD_CHAR255_11 to 17

            if child_char255_18 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (SELECT 1 FROM GOM_EVENT_LISTEDNESS l
                    where l.master_id = e2br3_e.master_id
                    and l.revision= e2br3_e.revision
                    and e2br3_e.master_id = gm.master_id
                    and e2br3_e.revision= gm.revision
                    and UPPER(l.DATASHEET_NAME) IN(SELECT
                                regexp_substr('''
                         || upper(child_char255_18)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || upper(child_char255_18)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                        )
            )';
            end if;

            if child_char255_7 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (  SELECT
                        1
                    FROM gom_process_master x

                    JOIN meddra_x_collection c ON c.collection_id = x.master_id
                            AND c.collection_revision = x.revision
                    JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                    JOIN GOM_E2BR3_d_7_1_r e2br3_d7 ON c.meddra_llt_code = e2br3_d7.D_7_1_R_1B
                    WHERE
                        x.current_revision = 1
                        and  nvl(master_deactivated, 0) = 0
                        and e2br3_d7.master_id = gm.master_id
                        and e2br3_d7.revision = gm.revision
                        AND x.master_id IN (
                            SELECT
                                regexp_substr('''
                         || child_char255_7
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                            FROM
                                dual
                            CONNECT BY
                                regexp_substr('''
                         || child_char255_7
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL

                        )
                        )';
            end if;-- Ending for child_char255_7 (MedDRA query - Med history)
            if child_char255_23 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (    SELECT
                                1
                            FROM gom_process_master x

                            JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                    AND c.collection_revision = x.revision
                            JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                                    AND tc.SELECTION_TYPE = ''I''
                            JOIN GOM_E2BR3_d_9_2_r e2br3_d9 ON c.meddra_llt_code = e2br3_d9.D_9_2_R_1B
                            WHERE
                                x.current_revision = 1
                               and  nvl(master_deactivated, 0) = 0
                                and e2br3_d9.master_id = gm.master_id
                            and e2br3_d9.revision = gm.revision

                            AND x.master_id IN (
                                SELECT
                                    regexp_substr('''
                         || child_char255_23
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                                FROM
                                    dual
                                CONNECT BY
                                    regexp_substr('''
                         || child_char255_23
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                            )
                ) ';
            end if; --End of child_char255_23
            if child_char255_24 is not null then
                v_sql := v_sql
                         || 'AND EXISTS
                (  SELECT
                        1
                    FROM gom_process_master x

                    JOIN meddra_x_collection c ON c.collection_id = x.master_id
                            AND c.collection_revision = x.revision
                    JOIN TERM_LEVEL_X_COLLECTION tc ON tc.code = to_char(c.meddra_pt_code)
                            AND tc.SELECTION_TYPE = ''I''
                    JOIN GOM_E2BR3_d_9_4_r e2br3_d9r ON c.meddra_llt_code = e2br3_d9r.D_9_4_R_1B
                    WHERE
                        x.current_revision = 1
                        and  nvl(master_deactivated, 0) = 0
                        and e2br3_d9r.master_id = gm.master_id
                        and e2br3_d9r.revision = gm.revision
                        AND x.master_id IN (
                         SELECT
                            regexp_substr('''
                         || child_char255_24
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                        FROM
                            dual
                        CONNECT BY
                            regexp_substr('''
                         || child_char255_24
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                    )
                ) ';
            end if; --End of child_char255_24
            if child_char255_30 is not null then -- pateint sex --d_2_3
                v_sql := v_sql
                         || 'AND EXISTS
                   (    select 1 from gom_e2br3_e gee
                         where   gee.master_id = gm.master_id
                         and gee.revision = gm.revision
                         and UPPER(e2br3_e.DEV_INCIDENT_CLASSIFICATION) IN
                         (
                         SELECT
                            regexp_substr('''
                         || upper(child_char255_30)
                         || ''','''
                         || '[^:]+'
                         || ''', 1, level)
                        FROM
                            dual
                        CONNECT BY
                            regexp_substr('''
                         || upper(child_char255_30)
                         || ''', '''
                         || '[^:]+'
                         || ''', 1, level) IS NOT NULL
                    )
                ) ';
            end if;

            if child_char255_28 in ( '1', '2', '3', '4', '5',
                                     '6', '7', '8', '9', 'UNK',
                                     'NI', 'ASKU', 'NASK', 'MSK' --Added for HLP 12005
                                      ) then -- pateint sex --d_2_3
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_e2br3_d ged

                         where   ged.master_id = gm.master_id
                         and ged.revision = gm.revision

                         and ged.d_5 ='''
                         || child_char255_28
                         || '''                      ) ';
            end if; --End of child_char255_28
            if child_char255_29 in ( '0', '1', '2', '3', '4',
                                     '5', '6' ) then -- d_2_3 Patient age group
                v_sql := v_sql
                         || 'AND EXISTS
                   ( select 1 from gom_e2br3_d ged

                         where   ged.master_id = gm.master_id
                         and ged.revision = gm.revision

                          AND   ged.D_2_3 = '''
                         || child_char255_29
                         || '''

                ) ';
            end if; --End of child_char255_29
        --if child_date_1 is not null then
        --    v_sql := v_sql ||
        --        '
        --AND (
        --        select 1 from gom_e2br3_c gec
        --                 where   gec.master_id = gm.master_id
        --                 and gec.revision = gm.revision
        --                 and TO_DATE(substr(gec.c_1_4, 1, 8),''YYYYMMDD'')>= ('''||child_date_1||''')
        --)
        --        ';
        --end if ; --End of child_date_1(Period Start Date)
        --if child_date_2 is not null then
        --    v_sql := v_sql ||
        --        '
        --AND (
        --        select 1 from gom_e2br3_c gec
        --                 where   gec.master_id = gm.master_id
        --                 and gec.revision = gm.revision
        --                 and TO_DATE(substr(gec.c_1_5, 1, 8),''YYYYMMDD'')>= ('''||child_date_2||''')
        --)
        --        ';
        --end if ; --End of child_date_2(Period End Date)
            if child_char255_36 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (
                   SELECT 1
                   FROM gom_e2br3_c_2_r gecr
                       where  gecr.master_id = gm.master_id
                        AND gecr.revision = gm.revision
--                        AND e2br3_e.master_id = gm.master_id
--                        AND e2br3_e.revision = gm.revision
                        AND ( gecr.c_2_r_3 in  (
                           SELECT regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) AS country
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                       OR e2br3_e.e_i_9 in (
                       SELECT regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) AS country
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char255_36
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                   )
               )
            ';
            end if; -- ending for CHILD_CHAR255_36(case country)
            if child_char4000_10 is not null then
                v_sql := v_sql
                         || 'AND EXISTS (
                   SELECT 1
                   FROM gom_process_master gme
                   WHERE gme.master_id =  gm.master_id
                   and gme.revision=gm.revision
                   AND gm.master_id IN
                   (
                           SELECT regexp_substr('''
                         || child_char4000_10
                         || ''', ''[^:]+'', 1, level)
                           FROM dual
                           CONNECT BY regexp_substr('''
                         || child_char4000_10
                         || ''', ''[^:]+'', 1, level) IS NOT NULL
                       )
                   )
            ';
            end if; -- ending for CHILD_CHAR4000_10(list of case numbers)
        end if; -- ending for flt_flg
    end if;

    begin
        execute immediate v_sql
        bulk collect
        into l_master_list;

-- Enable for local debug
--dbms_output.put_line (v_sql);
    exception
        when others then
            raise; -- Dont hide errors in SQL generation - that will secretly cause data discrepancies not visible to end users
    end;
    return  --'a';
     l_master_list;
end;
/

