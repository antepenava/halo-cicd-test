-- liquibase formatted sql
-- changeset HALO:1764243450540 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_page_5903_sql.sql
-- sqlcl_snapshot src/database/halo/functions/get_page_5903_sql.sql:null:076bef5ae0fd56b9d7bf76ebfbc4014e58727594:create

create or replace function halo.get_page_5903_sql (
    p5903_query_type                             in varchar2 default null,
    p5903_standard_label_num_3                   in number default null,
    p5903_product_code_num_4                     in number default null,
    p5903_term_collection_name_num_5             in number default null,
    p5903_retired_yn                             in number default null,
    p5903_last_activation_date_from_child_date_1 in date default null,
    p5903_last_activation_date_to_child_date_2   in date default null
) return clob is

    l_sql       clob;
    l_buffer    clob;
    l_date_to   varchar2(20) := to_char(p5903_last_activation_date_to_child_date_2, 'DD-MM-YYYY');
    l_date_from varchar2(20) := to_char(p5903_last_activation_date_from_child_date_1, 'DD-MM-YYYY');
begin
    dbms_lob.createtemporary(l_sql, false);
    dbms_lob.createtemporary(l_buffer, false);
    l_buffer := 'SELECT DISTINCT
        gm.master_id                                                                                    AS MASTER_ID
        ,nvl((Select lv_charval1 from halo.gom_lv where lv_refid = 102840 and lv_numval1 = c.child_num_9), ''Not Entered'')   
                                                                                                        AS "QUERY TYPE"
        ,C.child_char255_2                                                                              AS "QUERY NAME"
        ,gm.master_title
        ,gm.revision                                                                                    AS "REVISION"
        ,gm.current_revision                                                                            AS "CURRENT VERSION"
        ,gm.master_approved_revision
        ,DECODE (gm.master_wf_id, 2586, ''No'', 2590, ''Yes'')                                              AS "RETIRED"
        ,nvl((Select lv_charval1 from halo.gom_lv where lv_refid = 102841 and lv_numval1 = c.child_num_8), ''N/A'')   
                                                                                                        AS "STANDARD LABEL"
        ,nvl((Select lv_charval1 from halo.gom_lv where lv_refid = 102845 and lv_numval1 = c.child_num_10), ''N/A'')  
                                                                                                        AS "PRODUCT CODE"
    /*SQL to locate the date the query was last activated*/
        ,(
            SELECT TO_DATE(TRUNC(MAX(wf_task_instance_completedtime)), ''DD-MON-YYYY'') FROM halo.gom_wf_Task_instance 
            WHERE wf_task_instance_wfcomplete = 1 AND wf_task_processrecordid = gm.master_id)           AS "LAST QUERY ACTIVATION DATE"
    /* Flattened PTs from MEDDRA_X_COLLECTIONS*/
        ,m.MEDDRA_PT_NAME                                                                               AS "INCLUDED PREFERRED TERMS"
        ,nvl((Select lv_charval1 from halo.gom_lv where lv_refid = 102874 and lv_numval1 = m.indiv_scope), ''N/A'')   
                                                                                                        AS "SCOPE"
        ,nvl(m.orig_from_category, ''N/A'')                                                               AS "CATEGORY"
        ,nvl(m.orig_from_lvl, ''N/A'')                                                                    AS "SOURCE COLLECTION TERM LEVEL"
        ,nvl(m.orig_from_weight, ''N/A'')                                                                 AS "WEIGHT"

    FROM ';
    dbms_lob.append(l_sql, l_buffer);
    l_buffer := 'halo.gom_process_master gm JOIN halo.gom_process_child c ON gm.master_id = c.child_id AND gm.revision = c.child_revision AND c.page_id = 291
JOIN halo.meddra_x_collection m ON gm.master_id = m.collection_id AND gm.revision = m.collection_revision
WHERE
/* Include MQs in both active and retired WFs */
    (gm.master_wf_id = 2586 OR master_wf_id = 2590)
    AND gm.master_approved_revision = 1
/* Removes excluded terms */
    AND m.selection_type <> ''E''
/* APEX page filters: */
/* P5903_QUERY_TYPE */
    AND 
        (c.child_num_9 IN (
                            SELECT
                                REGEXP_SUBSTR(
        '''
                || p5903_query_type
                || ''', ''[^:]+'', 1, LEVEL
                                )
                            FROM
                                DUAL
                            CONNECT BY
                                REGEXP_SUBSTR(
        '''
                || p5903_query_type
                || ''', ''[^:]+'', 1, LEVEL
                                ) IS NOT NULL
                ) OR '''
                || p5903_query_type
                || ''' IS NULL)

/* P5903_STANDARD_LABEL_NUM_3 */
    AND (c.child_num_8 = '
                || nvl(p5903_standard_label_num_3, -1)
                || ' OR '
                || nvl(p5903_standard_label_num_3, -1)
                || ' = -1)
/* P5903_PRODUCT_CODE_NUM_4 */
    AND (c.child_num_10 = '
                || nvl(p5903_product_code_num_4, -1)
                || ' OR '
                || nvl(p5903_product_code_num_4, -1)
                || ' = -1)
/* P5903_TERM_COLLECTION_NAME_NUM_5 */
    AND (gm.master_id = '
                || nvl(p5903_term_collection_name_num_5, -1)
                || ' OR '
                || nvl(p5903_term_collection_name_num_5, -1)
                || ' = -1)
/* P5903_RETIRED_YN */
    AND (gm.master_wf_id = '
                || nvl(p5903_retired_yn, -1)
                || ' OR '
                || nvl(p5903_retired_yn, -1)
                || ' = -1)
/* P5903_LAST_ACTIVATION_DATE_FROM_CHILD_DATE_1 */
    AND (SELECT CASE
        WHEN (SELECT MAX(wf_task_instance_completedtime)
                FROM halo.gom_wf_Task_instance
                WHERE wf_task_instance_wfcomplete = 1 
                AND wf_task_processrecordid = gm.master_id) >= TO_TIMESTAMP('''
                || nvl(l_date_from, '01-01-1900')
                || ''', ''DD-MM-YYYY'')
                THEN 1
        ELSE 0 END tmp FROM dual) = 1 
/* P5903_LAST_ACTIVATION_DATE_TO_CHILD_DATE_2 */
    AND (SELECT CASE

        WHEN (SELECT MAX(wf_task_instance_completedtime)
                FROM halo.gom_wf_Task_instance
                WHERE wf_task_instance_wfcomplete = 1 
                AND wf_task_processrecordid = gm.master_id) <= TO_TIMESTAMP('''
                || nvl(l_date_to, '01-01-2200')
                || ''', ''DD-MM-YYYY'')
                THEN 1
        ELSE 0 END tmp FROM dual) = 1 ';

    dbms_lob.append(l_sql, l_buffer);
    return l_sql;
end;
/

