-- liquibase formatted sql
-- changeset HALO:1764324123944 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_apex_ir_report_sql.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_apex_ir_report_sql.sql:null:0e82b01a80dfabbfedd014c814e61190e9ec5cb1:create

create or replace function halo.gom_get_apex_ir_report_sql (
    p_page_id     in number,
    p_region_name in varchar2,
    p_report_name in varchar2 default null,
    p_default_sql in varchar2 default 'select 1 col1 from dual'
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns the output of an APEX Interactive report in JSON format  
-- Input/Output:        
    -- page_id:         Page ID (location of the IR Report) 
    -- region_name:     Name of the region containing the IR Report 
    -- report_name:     Name of the specific report instance to use. OBS: Logic not yet created 
-- Version:            1.0, 2022-08-06
--                     2.0, 2023-05-18 PSP Added filter on APP_ID to work in environments with multiple apps. 
------------------------------------------------ 
    l_report        apex_ir.t_report;
    l_region_id     number;
    l_report_id     number;
    l_res           number;
    l_colval        varchar2(8000);
    l_row           varchar2(8000);
    description_tab dbms_sql.desc_tab;
    l_col_count     number;
    l_bindvars      clob;
    l_sql           clob;
    l_quote         varchar2(10);
begin  
 
  -- OBS: Workaround to allow us to work on the APEX page (backend) - in that situation, we cannot use the apex functions as they will fail out of session state. This triggers a hardcoded SQL used during form building
    if v('APP_PAGE_ID') = p_page_id then  
    -- Verify that region (report) exists 
        begin
            select
                region_id
            into l_region_id
            from
                apex_application_page_regions
            where
                    region_name = p_region_name
                and page_id = p_page_id
                and source_type = 'Interactive Report'
                and application_id = v('APP_ID');

        end;  
    
    -- Verify that report exist - if not, then default to null 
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
                and report_type = 'PUBLIC'
                and application_id = v('APP_ID');

        exception
            when no_data_found then
                null;
        end;

        if l_region_id is not null then
            begin
                l_report := apex_ir.get_report(
                    p_page_id   => p_page_id,
                    p_region_id => l_region_id,
                    p_report_id => l_report_id
                );
            exception
                when others then  
            
            -- Failed to get report 
                    return null;
            end; 
        -- Get bind variables from saved report 
            l_sql := l_report.sql_query;
            for i in 1..l_report.binds.count loop
                l_quote := '''';
            --if is_number(l_report.binds(i).value) = 1 then
            --    l_quote := '';
            --end if;
                l_sql := replace(l_sql,
                                 ':'
                                 || lower(l_report.binds(i).name),
                                 ' '
                                 || l_quote
                                 || l_report.binds(i).value
                                 || l_quote);

            end loop;

        end if;

        return l_sql;
    else
        return p_default_sql;
    end if;
exception
    when others then
        return sqlerrm
               || ' PAGE: '
               || p_page_id
               || ' REGION '
               || l_region_id
               || ' REPORT '
               || l_report_id;
end;
/

