-- liquibase formatted sql
-- changeset HALO:1764324917520 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_create_apex_ir_case_series.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_create_apex_ir_case_series.sql:null:cc42379be9b1d3e0f3ecef9cec754ef27f292e3d:create

create or replace procedure halo.gom_create_apex_ir_case_series (
    p_page_id     in number,
    p_region_name in varchar2,
    p_report_name in varchar2 default null,
    p_column_no   in number default 1,
    p_series_id   in number default null,
    p_delete_time in timestamp default null,
    p_deleted     in number default null,
    p_create_time in timestamp default current_timestamp,
    p_comments    in varchar2 default null,
    p_status_id   in number default null,
    p_category_id in number default null
) is 
------------------------------------------------ 
-- Purpose:            Creates a case series from an interactive report SQL (CREATED IN TABLE RECORD_SERIES)
-- Input/Output:        
    -- page_id:         Page ID (location of the IR Report) 
    -- region_name:     Name of the region containing the IR Report 
    -- report_name:     Name of the specific report instance to use. OBS: Logic not yet created 
-- Version:            1.0, 2022-09-20, PSP https://insife.atlassian.net/browse/HLP-2392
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
    l_cur           number;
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
                and source_type = 'Interactive Report';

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
                and report_type = 'PUBLIC';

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
            end; 
        -- Get bind variables from saved report 
            l_cur := dbms_sql.open_cursor;
            dbms_sql.parse(l_cur, l_report.sql_query, dbms_sql.native);
            for i in 1..l_report.binds.count loop
                dbms_sql.bind_variable(
                    c     => l_cur,
                    name  => l_report.binds(i).name,
                    value => l_report.binds(i).value
                );
            end loop;

            dbms_sql.describe_columns(
                c       => l_cur,
                col_cnt => l_col_count,
                desc_t  => description_tab
            ); 
        -- Define columns in Cursor 
            for i in 1..l_col_count loop
                dbms_sql.define_column(l_cur, i, l_colval, 4000);
            end loop;

            l_res := dbms_sql.execute(l_cur);
            while ( dbms_sql.fetch_rows(l_cur) > 0 ) loop
                dbms_sql.column_value(l_cur, p_column_no, l_colval);
                insert into record_series (
                    series_id,
                    delete_time,
                    deleted,
                    master_id,
                    create_time,
                    comments,
                    status_id,
                    category_id
                ) values ( p_series_id,
                           p_delete_time,
                           p_deleted,
                           l_colval,
                           p_create_time,
                           p_comments,
                           p_status_id,
                           p_category_id );

            end loop;

            dbms_sql.close_cursor(l_cur);
        end if;

    end if;
end;
/

