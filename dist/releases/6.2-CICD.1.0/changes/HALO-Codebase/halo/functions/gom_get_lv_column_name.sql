-- liquibase formatted sql
-- changeset HALO:1764243469211 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_lv_column_name.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_lv_column_name.sql:null:a416d8729d46706f3a12956fb32c5d4c42bfa35a:create

create or replace function halo.gom_get_lv_column_name (
    p_colname in varchar2,
    p_refid   in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the name of a column for a list value (retrieved from the List value meta data configuration) 
-- Input/Output:        
--                     p_refid - ID of the list of value (in GOM_LV / GOM_LV_METADATA) 
--                     p_COLNAME - Name of the column as defeind in GOM_LV_METADATA 
--                     returns the column name configured in GOM_LV_METADATA (or actual table column name if not Meta configuration is found) 
-- Version:            2.0 
-- Changes:            1.0, 2018-02-03 Created (PSP) 
--                     2.0, Additional values added - charval 5 - 7 (PSP) 
------------------------------------------------ 
    columnname varchar2(255);
begin 
  -- Map column names into the GOM_LV_METADATA (defined on page 26) 
    columnname := p_colname;
    if p_colname = 'LV_NUMVAL1' then
        columnname := 'TEXTCOL5';
    end if;
    if p_colname = 'LV_NUMVAL2' then
        columnname := 'TEXTCOL6';
    end if;
    if p_colname = 'LV_NUMVAL3' then
        columnname := 'TEXTCOL14';
    end if;
    if p_colname = 'LV_CHARVAL1' then
        columnname := 'TEXTCOL7';
    end if;
    if p_colname = 'LV_CHARVAL2' then
        columnname := 'TEXTCOL8';
    end if;
    if p_colname = 'LV_DATEVAL1' then
        columnname := 'TEXTCOL9';
    end if;
    if p_colname = 'LV_DATEVAL2' then
        columnname := 'TEXTCOL10';
    end if;
    if p_colname = 'LV_CHARVAL3' then
        columnname := 'TEXTCOL13';
    end if;
    if p_colname = 'LV_CHARVAL4' then
        columnname := 'TEXTCOL15';
    end if;
    if p_colname = 'LV_CHARVAL5' then
        columnname := 'TEXTCOL1';
    end if;
    if p_colname = 'LV_CHARVAL6' then
        columnname := 'TEXTCOL3';
    end if;
    if p_colname = 'LV_CHARVAL7' then
        columnname := 'TEXTCOL4';
    end if;
    begin
        execute immediate 'select distinct '
                          || columnname
                          || ' from GOM_LV_METADATA WHERE REFID = '
                          || p_refid
                          || ' and ROWNUM = 1'
        into columnname;
    exception
        when others then
            columnname := p_colname;
    end;

    return columnname;
end;
/

