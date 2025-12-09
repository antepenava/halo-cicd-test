-- liquibase formatted sql
-- changeset HALO:1764324123603 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_apex_ir_cols_names.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_apex_ir_cols_names.sql:null:3267dd69039848e4dd576cdaaa47ad15361b71e3:create

create or replace function halo.gom_get_apex_ir_cols_names (
    p_page_id     in number,
    p_region_name in varchar2,
    p_report_name in varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns column names in an IR report (to assist with document template placeholder population). This function also formats value to replace JSON reserved characters.       
-- Input/Output:        
    -- page_id:         Page ID (location of the IR Report) 
    -- region_name:     Name of the region containing the IR Report 
    -- report_name:     Name of the specific report instance to use. OBS: Logic not yet created 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, Updated to allow blank report ID (defaults to current session report) 11-04-2021 PSP
------------------------------------------------ 
    l_report        apex_ir.t_report;
    l_region_id     number;
    l_report_id     number;
    l_result        clob;
    description_tab dbms_sql.desc_tab;
    l_col_count     number;
    l_cols          varchar2(4000);
    l_bindvars      varchar2(4000);
    l_cur           number;
begin
    dbms_lob.createtemporary(l_result, false);
    select
        region_id
    into l_region_id
    from
        apex_application_page_regions
    where
            region_name = p_region_name
        and page_id = p_page_id
        and source_type = 'Interactive Report';

    if l_region_id is not null then
        begin
            select
                report_id
            into l_report_id
            from
                apex_application_page_ir_rpt
            where
                    region_id = l_region_id
                and page_id = p_page_id
                and report_name = p_report_name
                and status = 'PUBLIC'
                and report_type = 'PUBLIC';

        exception
            when no_data_found then
                null; -- Default to null > APEX picks current session state report
        end;

        l_report := apex_ir.get_report(
            p_page_id   => p_page_id,
            p_region_id => l_region_id,
            p_report_id => l_report_id
        );

        l_cur := dbms_sql.open_cursor;
        dbms_sql.parse(l_cur, l_report.sql_query, dbms_sql.native); 
       
       -- Get bind variables from saved report 

        for i in 1..l_report.binds.count loop
            l_bindvars := l_bindvars
                          || 'Name: '
                          || l_report.binds(i).name
                          || '. Value: '
                          || l_report.binds(i).value
                          || chr(10);
        end loop; 
       
      -- Get cursor column details 
        dbms_sql.describe_columns(
            c       => l_cur,
            col_cnt => l_col_count,
            desc_t  => description_tab
        ); 
      -- 

        for i in 1..l_col_count loop
            l_cols := l_cols
                      || '{COL'
                      || i
                      || '}: '
                      || description_tab(i).col_name
                      || chr(10);
        end loop;

        dbms_sql.close_cursor(l_cur);
        l_result := trim(trailing ',' from 'REPORT FILTERS:'
                                           || chr(10)
                                           || l_bindvars
                                           || chr(10)
                                           || chr(10)
                                           || 'Document Placeholder / Column name: '
                                           || chr(10) || l_cols);

    end if;

    return l_result;
end;
/

