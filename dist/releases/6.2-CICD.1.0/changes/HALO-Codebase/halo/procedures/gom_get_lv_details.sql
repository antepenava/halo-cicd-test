-- liquibase formatted sql
-- changeset HALO:1764246489732 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_get_lv_details.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_get_lv_details.sql:null:588882945930c6cb94ae12377f4ec132933d940f:create

create or replace procedure halo.gom_get_lv_details (
    pi_refid   in number,
    po_refname out varchar2,
    po_sql     out varchar2,
    po_no_cols out number,
    po_no_rows out number
) is 
--------------------------------------------------------------------------
-- Purpose:           This procedure generates a decoded (according to GOM LV_METADATA table) sql for a given list value ref id. 
--                    Additionaly, it returns the name of the LV, the number of columns in the generated sql and the actual the number values configured for the LV.  
-- Input/Output:      PI_REFID: GOM_LV REFID 
--                    PO_REFNAME: List Value Name 
--                    PO_SQL: List Value SQL
--                    PO_NO_COLS: Number of columns selected in PO_SQL
--                    PO_NO_ROWS: Number of values configured in the LV             
-- Changes:           1.0, 2022-11-21, JD: Created 
--					  2.0, 2024-06-21, AJ: HLP-9407 added columsn to GOM_LV table
--------------------------------------------------------------------------
    lv_sql        varchar2(4000);
    v_cols        number := 7;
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
    v_showcol17   number; --CHARVAL8
    v_showcol18   number; --CHARVAL9
    v_showcol19   number; --LANGUAGE CODE
    v_showcol20   number; --NUMVAL5
    v_showcol21   number; --NUMVAL6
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
    v_headercol17 varchar2(50); --CHARVAL8
    v_headercol18 varchar2(50); --CHARVAL9
    v_headercol19 varchar2(50); --LANGUAGE CODE
    v_headercol20 varchar2(50); --NUMVAL5
    v_headercol21 varchar2(50); --NUMVAL6
begin
    begin
        select
            lv_charval1
        into po_refname
        from
            gom_lv
        where
                lv_refid = 15
            and lv_numval1 = pi_refid;

    exception
        when others then
            po_refname := null;
            po_sql := null;
            po_no_cols := 0;
            po_no_rows := 0;
            return;
    end;

    select
        count(*)
    into po_no_rows
    from
        gom_lv
    where
        lv_refid = pi_refid;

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
            showcol16,
            showcol17,
            showcol18,
            showcol19,
            showcol20,
            showcol21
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
            v_showcol16,
            v_showcol17,
            v_showcol18,
            v_showcol19,
            v_showcol20,
            v_showcol21
        from
            gom_lv_metadata
        where
            refid = pi_refid;

    exception
        when others then
            po_refname := null;
            po_sql := null;
            po_no_cols := 0;
            po_no_rows := 0;
            return;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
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
        v_cols := v_cols + 1;
    end if;

    if v_showcol17 = 1 then
        select
            nvl(
                replace(textcol17, '"', ''''),
                '-'
            )
        into v_headercol17
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL17, "LV_CHARVAL8") "'
                  || v_headercol17
                  || '"';
        v_cols := v_cols + 1;
    end if;

    if v_showcol18 = 1 then
        select
            nvl(
                replace(textcol18, '"', ''''),
                '-'
            )
        into v_headercol18
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL18, "LV_CHARVAL9") "'
                  || v_headercol18
                  || '"';
        v_cols := v_cols + 1;
    end if;

    if v_showcol19 = 1 then
        select
            nvl(
                replace(textcol19, '"', ''''),
                '-'
            )
        into v_headercol19
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL19, "LV_LANGUAGE_CODE") "'
                  || v_headercol19
                  || '"';
        v_cols := v_cols + 1;
    end if;

    if v_showcol20 = 1 then
        select
            nvl(
                replace(textcol20, '"', ''''),
                '-'
            )
        into v_headercol20
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL20, "LV_NUMVAL5") "'
                  || v_headercol20
                  || '"';
        v_cols := v_cols + 1;
    end if;

    if v_showcol21 = 1 then
        select
            nvl(
                replace(textcol21, '"', ''''),
                '-'
            )
        into v_headercol21
        from
            gom_lv_metadata
        where
            refid = pi_refid;

        lv_sql := lv_sql
                  || ', '
                  || 'GET_GOM_LV_DECODE_VALUE(LV_REFID, LOVCOL21, "LV_NUMVAL5") "'
                  || v_headercol21
                  || '"';
        v_cols := v_cols + 1;
    end if;

    lv_sql := lv_sql
              || ', (SELECT PROCESS FROM VIEW_PROCESSES where PROCESS_ID = LV_LIMIT_TO_PROCESS) "Limit to Process"
	,(SELECT USERGROUP_NAME FROM GOM_USERGROUPS where USERGROUP_ID = LV_LIMIT_TO_GROUP) "Limit to Group"
	, LV_REQUIREMENT "Requirement", DECODE(LV_IS_FACTORY, 1, ''Yes'','''') "Factory Value?" 
	from gom_lv 
	left join GOM_LV_METADATA on GOM_LV_METADATA.REFID = GOM_LV.LV_REFID 
	where LV_REFID = '
              || pi_refid;
    po_sql := lv_sql;
    po_no_cols := v_cols;
    gom_write_log('INFO GOM_GET_LV_DETAILS: '
                  || po_no_cols
                  || '-' || po_sql);
exception
    when others then
        gom_write_log('ERROR: GOM_GET_LV_DETAILS - general error: ' || sqlerrm);
end;
/

