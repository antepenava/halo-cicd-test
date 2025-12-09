-- liquibase formatted sql
-- changeset HALO:1764324123796 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_apex_ir_report_json.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_apex_ir_report_json.sql:null:1d600077022d4a6ec609e01920a34208447a6204:create

create or replace function halo.gom_get_apex_ir_report_json (
    p_page_id     in number,
    p_region_name in varchar2,
    p_report_name in varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns the output of an APEX Interactive report in JSON format  
-- Input/Output:        
    -- page_id:         Page ID (location of the IR Report) 
    -- region_name:     Name of the region containing the IR Report 
    -- report_name:     Name of the specific report instance to use. OBS: Logic not yet created 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, Updated to allow blank report ID (defaults to current session report) 11-04-2021 PSP
--                     3.0, Updated to allow 8000 chars in l_row and l_colval (basic field extension)
------------------------------------------------ 
    l_report        apex_ir.t_report;
    l_region_id     number;
    l_report_id     number;
    l_json          clob;
    l_cur           number;
    l_res           number;
    l_colval        varchar2(8000);
    l_row           varchar2(8000);
    description_tab dbms_sql.desc_tab;
    l_col_count     number;
    pre             varchar2(20) := '<w:p><w:r><w:t>';
    post            varchar2(20) := '</w:t></w:r></w:p>';
    linebreak       varchar2(10) := '<w:br/>';
    ambersand       varchar2(20) := ';'; 
   -- This is the "trigger" word to treat a column as raw docxtemplater text (e.g. to allow insertion of line breaks). If the IR report column includes the word, it will be treated as raw input 
    fulltextparam   varchar2(20) := 'FULLTEXT';
begin
    dbms_lob.createtemporary(l_json, false);
    dbms_lob.createtemporary(l_row, false); 
 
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
        exception
            when others then  
           -- Failed to get report 
                return null;
        end;

        l_cur := dbms_sql.open_cursor;
        dbms_sql.parse(l_cur, l_report.sql_query, dbms_sql.native); 
       -- Get bind variables from saved report 
        for i in 1..l_report.binds.count loop
            dbms_sql.bind_variable(
                c     => l_cur,
                name  => l_report.binds(i).name,
                value => l_report.binds(i).value
            );
        end loop; 
      -- Get cursor column details 
        dbms_sql.describe_columns(
            c       => l_cur,
            col_cnt => l_col_count,
            desc_t  => description_tab
        ); 
      -- 
      -- Define columns in Cursor 
        for i in 1..l_col_count loop
            dbms_sql.define_column(l_cur, i, l_colval, 4000);
        end loop;

        l_res := dbms_sql.execute(l_cur); 
      -- Loop through rows 
        while ( dbms_sql.fetch_rows(l_cur) > 0 ) loop 
        -- Loop through columns 
            dbms_lob.writeappend(l_json,
                                 length('{'),
                                 '{');
            for i in 1..l_col_count loop
                dbms_sql.column_value(l_cur, i, l_colval); 
            -- POPULATE and escape special characters reserved in JSON 
                l_colval := replace(l_colval, '\', '\\');
                l_colval := replace(l_colval, '"', '\"');
                if instr(
                    upper(description_tab(i).col_name),
                    fulltextparam
                ) > 0 then
                    l_colval := replace(l_colval,
                                        chr(10),
                                        linebreak);
                    l_colval := replace(l_colval,
                                        chr(13),
                                        linebreak);
                    l_colval := replace(l_colval,
                                        chr(9),
                                        '\t');
                    l_colval := replace(l_colval, '&', ambersand);
                    l_row := '"COL'
                             || i
                             || '":"'
                             || pre
                             || l_colval
                             || post
                             || '",';

                else
                    l_colval := replace(l_colval,
                                        chr(13),
                                        '\r');
                    l_colval := replace(l_colval,
                                        chr(10),
                                        '\n');
                    l_colval := replace(l_colval,
                                        chr(9),
                                        '\t');
                    l_row := '"COL'
                             || i
                             || '":"'
                             || l_colval
                             || '",';
                end if; 
 
            -- Enable here to use actual column names 
            -- l_json := l_json || '"' || description_tab(i).col_name || '":"' || l_colval || '",'; 
            -- Enable here to use hardcoded column names / Numbers 

                dbms_lob.writeappend(l_json,
                                     length(l_row),
                                     l_row);
            end loop;

            l_json := trim(trailing ',' from l_json)
                      || '},';
        end loop;

        dbms_sql.close_cursor(l_cur);
        l_json := trim(trailing ',' from l_json);
    end if;

    return l_json;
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

