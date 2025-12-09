-- liquibase formatted sql
-- changeset HALO:1764324107641 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\func_report_list_criteria.sql
-- sqlcl_snapshot src/database/halo/functions/func_report_list_criteria.sql:null:64d6432e77dbbe26bff216a978cdf0ac9a5be654:create

create or replace function halo.func_report_list_criteria (
    i_master_id in number
) return typ_report_criteria_list 
------------------------------------------------  
-- Purpose:            Supporting function - handles filters related to page 182
-- Input/Output:       i_master_id: Id of the filter record
-- Version:            1.0, Raj Kumar, 2024-07-07, Created, HLP-9479 (psp, 09/07/2024, Added header and ported to halodev. Updated to use page 182.)
--                     2.0, PSP, 2024-07-23, Added ATC code filters (HLP-9000) 
--                     3.0, PSP, 2024-07-23, Bug fixed master_id reference to use wf_task_processrecordid + update of date filter formatting (in filter on gom_wf_task_instance) HLP-9023 
--                     4.0, PSP, 2024-07-25, General update to raise exceptions to the caller (errors in the SQL generation should always be surfaced to avoid silent data errors) 
--                     5.0, PSP, 2024-07-26, HLP-9864 - Bug fix (ATC codes) 
--                     6.0, PSP, 2024-07-28, HLP-9920, Updated study filter to use study_id from the filter page (182) (mapped against sponsor-study-number stored in the underlying data table)
--                     7.0, PSP, 2024-07-28, HLP-8859, HLP-9918, Added drug-name-override, Added filter support for substance group. Added join on gom_process_master for all MPs (to ensure correct logic for revisioned MPs) 
--                     8.0, PSP, 2024-07-29, HLP-9020, Updated filter to combine the record state and date range criteria (see v_recordStateCond)
--                     9.0, PSP, 2024-08-07, HLP-10033, Updated term collection filter construct from exists to in (performance) 
--                     10.0, PSP, 2024-08-09, HLP-10047, Updated to support config. from other records
--                     11.1, PSP, 2024-08-13, HLP-100002, Updated ATC code logic (adding missing join to GK)
--                     11.2, PSP, 2024-08-14, HLP-10029, Updated all filters using MP_PI link table to respect the nullified date on the table. 
--                     11.3, PSP, 2024-08-18, HLP-10134, Added central receipt date 
 
------------------------------------------------  
 is

    l_master_list          halo.typ_report_criteria_list;
    child_num_30           gom_process_child.child_num_30%type;
    child_date_1           gom_process_child.child_date_1%type;
    child_date_2           gom_process_child.child_date_2%type;
    child_date_3           gom_process_child.child_date_3%type;
    child_char255_21       gom_process_child.child_char255_21%type;
    child_num_20           gom_process_child.child_num_20%type;
    child_char4000_5       gom_process_child.child_char4000_5%type;
    child_char4000_4       gom_process_child.child_char4000_4%type;
    child_char4000_7       gom_process_child.child_char4000_7%type;
    child_char255_11       gom_process_child.child_char255_11%type;
    child_char255_12       gom_process_child.child_char255_12%type;
    child_char255_13       gom_process_child.child_char255_13%type;
    child_char255_14       gom_process_child.child_char255_14%type;
    child_char255_15       gom_process_child.child_char255_15%type;
    child_char255_16       gom_process_child.child_char255_16%type;
    child_char255_17       gom_process_child.child_char255_17%type;
    child_char255_20       gom_process_child.child_char255_20%type;
    child_char255_1        gom_process_child.child_char255_1%type;
    child_char4000_1       gom_process_child.child_char4000_1%type;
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
    meddraversion          meddra_low_level_term.meddra_version%type;
    child_char255_28       gom_process_child.child_char255_28%type;
    child_char255_29       gom_process_child.child_char255_29%type;
    child_char255_19       gom_process_child.child_char255_19%type;
    child_char4000_9       gom_process_child.child_char4000_9%type;
    flt_flg                number := 0;
    v_sql                  varchar2(32000);
    v_recordstatecond      varchar2(500) := '';
    l_linkedconfigid       number;
    l_linkedconfigrevision number;
 
--   sql_filter SYS_REFCURSOR;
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
            child_date_2,
            child_date_3,
            child_char255_1,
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
            decode(
                to_char(child_char255_22),
                '1',
                'TRUE',
                'FALSE'
            )                                                                   child_char255_22,
            child_char255_23,
            child_char255_24,
            child_char4000_1,
            child_char4000_5,
            child_char4000_6,
            child_char4000_7,
            halo.gom_get_common_profile_value('Dictionaries', 'MedDRA version') meddraversion,
            decode(child_char255_28, 'Male', '1', 'Female', '2',
                   '3')                                                         child_char255_28,
            child_char255_29,
            child_char255_19,
            child_char4000_9,
            child_char255_38,
            child_char255_39,
            child_char4000_8,
            child_char4000_4
        into
            child_num_20,
            child_num_21,
            child_num_30,
            child_date_1,
            child_date_2,
            child_date_3,
            child_char255_1,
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
            child_char255_22,
            child_char255_23,
            child_char255_24,
            child_char4000_1,
            child_char4000_5,
            child_char4000_6,
            child_char4000_7,
            meddraversion,
            child_char255_28,
            child_char255_29,
            child_char255_19,
            child_char4000_9,
            child_char255_38,
            child_char255_39,
            child_char4000_8,
            child_char4000_4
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

    if flt_flg = 1 then
        if child_num_21 = 1 then -- Completed only
            v_recordstatecond := 'and nvl(mas.master_workflow_complete, 0) = 1 ';
        elsif child_num_21 = 2 then -- Current only
            v_recordstatecond := ' and mas.current_revision = 1 ';
        else
            v_recordstatecond := ''; -- All revisions (ignore record state)    
        end if; -- ending for child_num_21(Record State)

        v_sql := '
SELECT
obj_report_criteria_list(gm.master_id, gm.revision,gk.id,e2br3_e.id)
FROM
gom_process_master gm
join GOM_E2BR3_G_K gk on gm.master_id = gk.master_id
                                   and gm.revision = gk.revision
                                    AND g_k_1 IN (1,4,3)
join gom_e2br3_e e2br3_e  on  e2br3_e.master_id = gm.master_id
                             AND e2br3_e.revision = gm.revision
WHERE
nvl(gm.master_deactivated, 0) = 0
AND gm.master_wf_id  in(901)  ';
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
        end if; -- Include invalid cases
--------------
        if child_char4000_4 is not null then
            v_sql := v_sql
                     || 'AND EXISTS (select 1 from (
select distinct a.master_id, a.revision, 
TRIM(REGEXP_SUBSTR(ingredient_names, ''[^;]+'', 1, level)) AS split_value
from (
select gk.master_id, gk.revision, gk.g_k_1, gk.sort_order, gk.whodrug_id, gk.whodrug_version,
wcf.drug_name,wcf.product_type,wcf.atc_names, wcf.ingredient_names
--wcf.*, gk.* 
from 
halo.gom_e2br3_g_k gk join halo.whodd_c_full wcf on 
(gk.whodrug_id = wcf.drug_record_num and wcf.drug_code_l2 is null)
or (gk.whodrug_id = wcf.drug_code_l2 and wcf.drug_code_l3 is null)
or (gk.whodrug_id = wcf.drug_code_l3 and wcf.drug_code_l4 is null)
or (gk.whodrug_id = wcf.drug_code_l4 and wcf.drug_code_l5 is null)
or (gk.whodrug_id = wcf.drug_code_l5)
join halo.whodd_c_version wcv on wcv.whodd_c_version_id = wcf.whodd_c_version_id
and wcv.short_version = gk.whodrug_version
where wcv.language_code = ''EN'')a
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
------------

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
        end if; -- Include invalid cases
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
        end if; -- Exclude invalid cases
 
-- Date filters
        if child_num_30 = 0 then
            if
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is null
            then
                v_sql := v_sql
                         || ' 
        AND (
            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
            '
                         || v_recordstatecond
                         || '
            WHERE           substr(gec.c_1_4, 1, 8) >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
                            and substr(gec.c_1_4, 1, 8) <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''                  
            )                                           
          )
        ';

            elsif
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is not null
            then
                v_sql := v_sql
                         || ' 
        AND (
            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
            '
                         || v_recordstatecond
                         || '
                WHERE       substr(gec.c_1_4, 1, 8) >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
 
                            and substr(gec.c_1_4, 1, 8) <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''
                            and substr(gec.c_1_4, 1, 8) >=  '''
                         || to_char(child_date_3, 'YYYYMMDD')
                         || ''' )                                           
          )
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
    AND (
        gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
        join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
        '
                         || v_recordstatecond
                         || '
        WHERE 
                         substr(gec.c_1_5, 1, 8) >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
                        and substr(gec.c_1_5, 1, 8) <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''
 
        )                                           
    )
        ';

            elsif
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is not null
            then
                v_sql := v_sql
                         || ' 
    AND (
    gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
    join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
    '
                         || v_recordstatecond
                         || '
    WHERE 
                      substr(gec.c_1_5, 1, 8) >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''                    
                     and substr(gec.c_1_5, 1, 8) <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''
                     and  substr(gec.c_1_5, 1, 8) >=  '''
                         || to_char(child_date_3, 'YYYYMMDD')
                         || '''
    )                                           
  )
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
    AND (
    gm.revision = (SELECT max ( gi.process_record_revision ) FROM gom_wf_task_instance gi 
                   join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
                    '
                         || v_recordstatecond
                         || '
                   WHERE 
                    gi.wf_task_instance_completed = 1
                   and gi.wf_task_instance_wfcomplete = 1
                   and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
                   and to_char(gi.wf_task_instance_completedtime, ''YYYYMMDD'') <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''
                   )                                           
    )
    ';

            elsif
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is not null
            then
                v_sql := v_sql
                         || ' 
    AND (
    gm.revision = (SELECT xmax ( gi.process_record_revision ) FROM gom_wf_task_instance gi 
                    join gom_process_master mas on mas.master_id = gi.wf_task_processrecordid and mas.revision = gi.process_record_revision and mas.master_id = gm.master_id
                    '
                         || v_recordstatecond
                         || '
                   WHERE gi.wf_task_processrecordid = gm.master_id
                   AND gi.wf_task_instance_completed = 1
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
                         || '''
    ))
';
            end if;
        elsif child_num_30 = 3 then -- Central receipt date
            if
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is null
            then
                v_sql := v_sql
                         || ' 
        AND (
            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
            '
                         || v_recordstatecond
                         || '
            WHERE           TO_CHAR(gec.central_receipt_date, ''YYYYMMDD'') >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
                            and TO_CHAR(gec.central_receipt_date, ''YYYYMMDD'') <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''                  
            )                                           
          )
        ';

            elsif
                child_date_1 is not null
                and child_date_2 is not null
                and child_date_3 is not null
            then
                v_sql := v_sql
                         || ' 
        AND (
            gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec 
            join gom_process_master mas on mas.master_id = gec.master_id and mas.revision = gec.revision and mas.master_id = gm.master_id
            '
                         || v_recordstatecond
                         || '
                WHERE       TO_CHAR(gec.central_receipt_date, ''YYYYMMDD'') >=  '''
                         || to_char(child_date_1, 'YYYYMMDD')
                         || '''
 
                            and TO_CHAR(gec.central_receipt_date, ''YYYYMMDD'') <=  '''
                         || to_char(child_date_2, 'YYYYMMDD')
                         || '''
                            and TO_CHAR(gec.central_receipt_date, ''YYYYMMDD'') >=  '''
                         || to_char(child_date_3, 'YYYYMMDD')
                         || ''' )                                           
          )
        ';
            end if;
        end if; 
 
 
--ending  CHILD_NUM_30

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
        if child_char255_21 is not null then
            v_sql := v_sql
                     || ' 
    AND (gm.revision = (SELECT max ( gec.revision ) FROM gom_e2br3_c gec, GOM_LV GL  
                WHERE gec.master_id = gm.master_id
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
      )';
        end if; -- ending for child_char255_21
        if child_char255_1 is not null then
            v_sql := v_sql
                     || 'AND EXISTS
           ( select 1 from GOM_E2BR3_C gec 
                 where   gec.master_id = gm.master_id
                 and gec.revision = gm.revision
                 and gec.study_id in  (
                    SELECT
                        regexp_substr('''
                     || child_char255_1
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                     || child_char255_1
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level) IS NOT NULL
                )
        ) ';
        end if; -- child_char255_1 (study filter)
        if child_char4000_6 is not null then
            v_sql := v_sql
                     || '  AND EXISTS (
       select 1 from MAP_REPORTED_TERM M
        JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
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
                     || ' AND Exists(select 1 from MAP_REPORTED_TERM M
        JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
        JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID        
        JOIN GOM_PROCESS_MASTER MPM ON MPM.MASTER_ID = MP.MASTER_ID AND MPM.REVISION = MP.REVISION AND MPM.CURRENT_REVISION = 1 AND MASTER_DEACTIVATED = 0
        JOIN MPD_MP_PP PP  
            JOIN MPD_MP_PP_ING ING  
                JOIN MPD_SUBSTANCE S  
                    -- Substance groups 
                    JOIN MPD_SUBSTANCE_GROUP_SUBSTANCE GS  
                        JOIN MPD_SUBSTANCE_GROUP MSG  
                            JOIN GOM_PROCESS_MASTER MG ON MG.MASTER_ID = MSG.MASTER_ID AND MG.REVISION = MSG.REVISION AND MG.CURRENT_REVISION = 1 
                            AND NVL(MG.MASTER_DEACTIVATED, 0) = 0 
                        ON MSG.MPD_SUBSTANCE_GROUP_ID = GS.MPD_SUBSTANCE_GROUP_ID 
                    ON S.MPD_SUBSTANCE_ID = GS.MPD_SUBSTANCE_ID 
                ON ING.MPD_SUBSTANCE_ID = s.MPD_SUBSTANCE_ID 
            ON ING.MPD_MP_PP_ID = PP.MPD_MP_PP_ID 
        ON MP.MPD_MP_ID = PP.MPD_MP_ID 
        where M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
        and MG.MASTER_ID in  (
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
        end if; -- ending of child_char4000_8 (substance group filter)

        if child_char4000_9 is not null then
            v_sql := v_sql
                     || ' AND Exists(select 1 from MAP_REPORTED_TERM M
        JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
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

        if child_char255_19 is not null then
            v_sql := v_sql
                     || ' 
     AND instr( upper(gk.drug_name_override),  '''
                     || upper(child_char255_19)
                     || ''') > 0 ';
        end if; -- ending of CHILD_CHAR255_19 (drug name override)

        if child_char4000_1 is not null then
            v_sql := v_sql
                     || ' AND Exists(select 1 from MAP_REPORTED_TERM M
        JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL) --AND PI.NAME_VARIATION_TYPE_ID in (180,190)
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
        JOIN MPD_MP MP ON L.MPD_MP_ID = MP.MPD_MP_ID
        where M.MAP_REPORTED_TERM_ID = gk.MAP_REPORTED_TERM_ID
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
      )  ';
        end if; -- ending of child_char4000_1(product filter)
        if child_char255_22 = 'FALSE' then
            v_sql := v_sql
                     || ' 
     AND EXISTS
           ( select 1 from GOM_LV glp
                 where glp.LV_REFID = 502
                 and nvl(gk.g_k_2_5,'''
                     || 'false'
                     || ''') =  glp.lv_charval1
                 and UPPER(glp.lv_charval1) = '''
                     || child_char255_22
                     || '''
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
                        gom_event_listedness l
                    WHERE
                            l.master_id = gm.master_id
                        AND l.revision = gm.revision
                        AND ( l.assessment = TO_NUMBER('''
                     || child_char255_10
                     || ''')
                              AND l.event_id = TO_NUMBER(e2br3_e.ID)
                              AND l.product_id = TO_NUMBER(gk.ID) )
                        AND l.datasheet_name = nvl('''
                     || child_char255_18
                     || ''', l.datasheet_name)
 )';
        end if; ---Ending for child_char255_10(Listedness)
 
-- ATC codes
        if child_char255_38 is not null then
            v_sql := v_sql
                     || ' AND EXISTS
            (select 1 from MAP_REPORTED_TERM M
        JOIN MPD_PI PI on M.MPD_PI_ID = PI.MPD_PI_ID AND (PI.NULLIFIED_DATE IS NULL)
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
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
        JOIN MPD_PI_LINK_MP L ON M.MPD_PI_ID = L.MPD_PI_ID AND (L.NULLIFIED_DATE IS NULL)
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
                     || 'AND e2br3_e.E_I_2_1B IN (SELECT
                        c.meddra_llt_code
                    FROM
                             gom_process_master x
                        JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                                      AND c.collection_revision = x.revision
                    WHERE
                            x.current_revision = 1
                        AND nvl(master_deactivated, 0) = 0                        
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
        if child_char255_7 is not null then
            v_sql := v_sql
                     || 'AND EXISTS
        (SELECT
            1
        FROM gom_process_master x
        JOIN meddra_x_collection c ON c.collection_id = x.master_id
        AND c.collection_revision = x.revision                         
        WHERE
            x.current_revision = 1
            AND nvl(master_deactivated, 0) = 0
            AND c.meddra_llt_code IN (SELECT r.llt_code FROM view_gom_e2br3_d_7_1_r r
                WHERE
                    r.master_id = gm.master_id
                    AND r.revision = gm.revision
            )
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
        (SELECT 1 FROM gom_process_master x
                JOIN meddra_x_collection c ON c.collection_id = x.master_id
                                              AND c.collection_revision = x.revision
                WHERE
                    x.current_revision = 1
                    AND nvl(master_deactivated, 0) = 0
                    AND c.meddra_llt_code IN (SELECT m.llt_code FROM meddra_low_level_term m
                                              JOIN gom_e2br3_d_9_2_r r ON r.d_9_2_r_1b = m.llt_code
                                              WHERE
                                                    r.master_id = gm.master_id
                                                AND r.revision = gm.revision
                                                AND m.meddra_version = '''
                     || meddraversion
                     || '''
                                                AND m.language_code = '
                     || '''EN'''
                     || ' )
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
        (SELECT
            1
        FROM
        gom_process_master x
        JOIN meddra_x_collection c ON c.collection_id = x.master_id
        AND c.collection_revision = x.revision
        WHERE
            x.current_revision = 1
            AND nvl(master_deactivated, 0) = 0
            AND c.meddra_llt_code IN (SELECT m.llt_code FROM meddra_low_level_term m
                                      JOIN gom_e2br3_d_9_4_r r ON r.d_9_4_r_1b = m.llt_code
                                      WHERE
                                         r.master_id = gm.master_id
                                         AND r.revision = gm.revision
                                         AND m.meddra_version = '''
                     || meddraversion
                     || '''
                                         AND m.language_code = '
                     || '''EN'''
                     || ')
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
        if child_char255_28 in ( '1', '2' ) then -- pateint sex --d_2_3
            v_sql := v_sql
                     || 'AND EXISTS
           ( select 1 from gom_e2br3_d ged 
                 where   ged.master_id = gm.master_id
                 and ged.revision = gm.revision
                 and to_char(ged.d_5) in  (
                    SELECT
                        regexp_substr('''
                     || child_char255_28
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                     || child_char255_28
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level) IS NOT NULL
                )
        ) ';
        end if; --End of child_char255_28
        if child_char255_29 is not null then -- d_2_3 Patient age group
            v_sql := v_sql
                     || 'AND EXISTS
           ( select 1 from gom_e2br3_d ged ,
                               GOM_LV gl
                 where   ged.master_id = gm.master_id
                 and ged.revision = gm.revision
                  and gl.LV_REFID = 510 and gl.lv_numval1 = ged.D_2_3
                 and LV_CHARVAL1 in  (
                    SELECT
                        regexp_substr('''
                     || child_char255_29
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level)
                    FROM
                        dual
                    CONNECT BY
                        regexp_substr('''
                     || child_char255_29
                     || ''', '''
                     || '[^:]+'
                     || ''', 1, level) IS NOT NULL
                )
        ) ';
        end if; --End of child_char255_29
    end if; -- ending for flt_flg
    begin
        execute immediate v_sql
        bulk collect
        into l_master_list;  
 
-- Enable for local debug
        dbms_output.put_line(v_sql);
    exception
        when others then
            raise; -- Dont hide errors in SQL generation - that will secretly cause data discrepancies not visible to end users
    end;

    return 
 --'a';

     l_master_list;
end;
/

