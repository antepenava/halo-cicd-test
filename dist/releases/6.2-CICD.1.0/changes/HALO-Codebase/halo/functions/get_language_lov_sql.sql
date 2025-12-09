-- liquibase formatted sql
-- changeset HALO:1764243449652 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_language_lov_sql.sql
-- sqlcl_snapshot src/database/halo/functions/get_language_lov_sql.sql:null:c85bd085c9a9b48736ec2e83eb2fe0b1cb1f4695:create

create or replace function halo.get_language_lov_sql (
    p_master_wf_id in number,
    p_revision     in varchar2
) return varchar2 is
    l_sql varchar2(32767);
begin
    if p_master_wf_id = 20 then
        l_sql := q'[
            SELECT LK.LV_CHARVAL2 || ' (' || LK.LV_CHARVAL1 || ')' A,
                   LK.LV_CHARVAL1 B
            FROM   GOM_LV LK
            WHERE  LK.LV_REFID = 521
              AND EXISTS (
                    SELECT 1
                    FROM   GOM_MEDDRA_DICT_XML_FULL X
                    WHERE  X.LANGUAGE = LK.LV_CHARVAL1
                      AND  X.VERSION  = :P119_REVISION
              )
        ]';
    else
        l_sql := q'[
            SELECT LK.LV_CHARVAL2 || ' (' || LK.LV_CHARVAL1 || ')' A,
                   LK.LV_CHARVAL1 B
            /* NOTE: DO NOT FLIP FIELDS USING THIS VERSION TO THE "LANGUAGES" CODE LIST
               WITHOUT DETAILED IMPACT ASSESSMENT. */
            FROM   HALO.GOM_LV LK,
                   (SELECT DISTINCT lv_language_code
                      FROM gom_lv
                     WHERE LV_REFID = 104534) loc
            WHERE  LK.LV_REFID = 521
              AND  LK.LV_CHARVAL1 = loc.lv_language_code
        ]';
    end if;

-- 🔹 Print the SQL for debugging in SQL*Plus / SQL Commands
    dbms_output.put_line('Generated SQL:');
    dbms_output.put_line(l_sql);
    return l_sql;
end get_language_lov_sql;
/

