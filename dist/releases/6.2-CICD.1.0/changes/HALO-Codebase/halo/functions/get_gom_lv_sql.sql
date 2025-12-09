-- liquibase formatted sql
-- changeset HALO:1764243449468 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_gom_lv_sql.sql
-- sqlcl_snapshot src/database/halo/functions/get_gom_lv_sql.sql:null:30224025cf76a286974f48b8f1e7128a8fb12b9d:create

create or replace function halo.get_gom_lv_sql (
    pi_refid in number
) return varchar2 is 
--------------------------------------------------------------------------
-- Purpose:           This function generates a decoded (according to GOM LV_METADATA table) sql for a given list value ref id.   
-- Input/Output:      PI_REFID: GOM_LV REFID 
-- Changes:           1.0, 2022-11-21, JD: Created 
--------------------------------------------------------------------------
    lv_sql        varchar2(4000);
    v_showcol1    number; --LV_CHARVAL5
    v_showcol2    number; --LV_LASTCHANGED
    v_showcol3    number; --LV_CHARVAL6
    v_showcol4    number; --LV_CHARVAL7 / LV_REFID
    v_showcol5    number; --LV_NUMVAL1
    v_showcol6    number; --LV_NUMVAL2
    v_showcol7    number; --LV_CHARVAL1
    v_showcol8    number; --LV_CHARVAL2
    v_showcol9    number; --LV_DATEVAL1
    v_showcol10   number; --LV_DATEVAL2
    v_showcol11   number; --LV_SORTORDER
    v_showcol12   number; --LV_CREATETIME
    v_showcol13   number; --LV_CHARVAL3
    v_showcol14   number; --LV_NUMVAL3
    v_showcol15   number; --LV_CHARVAL4
    v_showcol16   number; --N/A
    v_headercol1  varchar2(50); --LV_CHARVAL5
    v_headercol2  varchar2(50); --LV_LASTCHANGED
    v_headercol3  varchar2(50); --LV_CHARVAL6
    v_headercol4  varchar2(50); --LV_CHARVAL7 / LV_REFID
    v_headercol5  varchar2(50); --LV_NUMVAL1
    v_headercol6  varchar2(50); --LV_NUMVAL2
    v_headercol7  varchar2(50); --LV_CHARVAL1
    v_headercol8  varchar2(50); --LV_CHARVAL2
    v_headercol9  varchar2(50); --LV_DATEVAL1
    v_headercol10 varchar2(50); --LV_DATEVAL2
    v_headercol11 varchar2(50); --LV_SORTORDER
    v_headercol12 varchar2(50); --LV_CREATETIME
    v_headercol13 varchar2(50); --LV_CHARVAL3
    v_headercol14 varchar2(50); --LV_NUMVAL3
    v_headercol15 varchar2(50); --LV_CHARVAL4
    v_headercol16 varchar2(50); --N/A
begin
    begin
        select
            showcol1,
            showcol2,
            showcol3,
            showcol4,
            showcol5,
            showcol6,
            showcol7,
            showcol8,
            showcol9,
            showcol10,
            showcol11,
            showcol12,
            showcol13,
            showcol14,
            showcol15,
            showcol16
        into
            v_showcol1,
            v_showcol2,
            v_showcol3,
            v_showcol4,
            v_showcol5,
            v_showcol6,
            v_showcol7,
            v_showcol8,
            v_showcol9,
            v_showcol10,
            v_showcol11,
            v_showcol12,
            v_showcol13,
            v_showcol14,
            v_showcol15,
            v_showcol16
        from
            gom_lv_metadata
        where
            refid = pi_refid;

    exception
        when others then
            return null;
    end;

    lv_sql := 'select lv_refid, (select LV_CHARVAL1 from gom_lv where LV_REFID = 15 and LV_NUMVAL1 = '
              || pi_refid
              || ') lv_refname, lv_id';
    if v_showcol1 = 1 then
        select
            nvl(
                replace(textcol1, '"', ''''),
                '-'
            )
        into v_headercol1
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL1, "LV_CHARVAL5") "'
                  || v_headercol1
                  || '"';
    end if;

    if v_showcol2 = 1 then
        select
            nvl(
                replace(textcol2, '"', ''''),
                '-'
            )
        into v_headercol2
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'to_char(LV_LASTCHANGED,''DD-MON-YYYY'') "'
                  || v_headercol2
                  || '"';
    end if;

    if v_showcol3 = 1 then
        select
            nvl(
                replace(textcol3, '"', ''''),
                '-'
            )
        into v_headercol3
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL3, "LV_CHARVAL6") "'
                  || v_headercol3
                  || '"';
    end if;

    if v_showcol4 = 1 then
        select
            nvl(
                replace(textcol4, '"', ''''),
                '-'
            )
        into v_headercol4
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL14, "LV_NUMVAL3") "'
                  || v_headercol4
                  || '"';
    end if;

    if v_showcol5 = 1 then
        select
            nvl(
                replace(textcol5, '"', ''''),
                '-'
            )
        into v_headercol5
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL5, "LV_NUMVAL1") "'
                  || v_headercol5
                  || '"';
    end if;

    if v_showcol6 = 1 then
        select
            nvl(
                replace(textcol6, '"', ''''),
                '-'
            )
        into v_headercol6
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL6, "LV_NUMVAL2") "'
                  || v_headercol6
                  || '"';
    end if;

    if v_showcol7 = 1 then
        select
            nvl(
                replace(textcol7, '"', ''''),
                '-'
            )
        into v_headercol7
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL7, "LV_CHARVAL1") "'
                  || v_headercol7
                  || '"';
    end if;

    if v_showcol8 = 1 then
        select
            nvl(
                replace(textcol8, '"', ''''),
                '-'
            )
        into v_headercol8
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL8, "LV_CHARVAL2") "'
                  || v_headercol8
                  || '"';
    end if;

    if v_showcol9 = 1 then
        select
            nvl(
                replace(textcol9, '"', ''''),
                '-'
            )
        into v_headercol9
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'to_char(LV_DATEVAL1,''DD-MON-YYYY'') "'
                  || v_headercol9
                  || '"';
    end if;

    if v_showcol10 = 1 then
        select
            nvl(
                replace(textcol10, '"', ''''),
                '-'
            )
        into v_headercol10
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'to_char(LV_DATEVAL2,''DD-MON-YYYY'') "'
                  || v_headercol10
                  || '"';
    end if;

    if v_showcol11 = 1 then
        select
            nvl(
                replace(textcol11, '"', ''''),
                '-'
            )
        into v_headercol11
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'LV_SORTORDER "'
                  || v_headercol11
                  || '"';
    end if;

    if v_showcol12 = 1 then
        select
            nvl(
                replace(textcol12, '"', ''''),
                '-'
            )
        into v_headercol12
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'to_char(LV_CREATETIME,''DD-MON-YYYY'') "'
                  || v_headercol12
                  || '"';
    end if;

    if v_showcol13 = 1 then
        select
            nvl(
                replace(textcol13, '"', ''''),
                '-'
            )
        into v_headercol13
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL13, "LV_CHARVAL3") "'
                  || v_headercol13
                  || '"';
    end if;

    if v_showcol14 = 1 then
        select
            nvl(
                replace(textcol14, '"', ''''),
                '-'
            )
        into v_headercol14
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL14, "LV_NUMVAL3") "'
                  || v_headercol14
                  || '"';
    end if;

    if v_showcol15 = 1 then
        select
            nvl(
                replace(textcol15, '"', ''''),
                '-'
            )
        into v_headercol15
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL15, "LV_CHARVAL4") "'
                  || v_headercol15
                  || '"';
    end if;

    lv_sql := lv_sql
              || ', (SELECT PROCESS FROM VIEW_PROCESSES where PROCESS_ID = LV_LIMIT_TO_PROCESS) "Limit to Process"
	,(SELECT USERGROUP_NAME FROM GOM_USERGROUPS where USERGROUP_ID = LV_LIMIT_TO_GROUP) "Limit to Group"
	, LV_REQUIREMENT "Requirement", DECODE(LV_IS_FACTORY, 1, ''Yes'','''') "Factory Value?" 
	from gom_lv 
	left join GOM_LV_METADATA on GOM_LV_METADATA.REFID = GOM_LV.LV_REFID 
	where LV_REFID = '
              || pi_refid;
    return lv_sql;
end;
/

