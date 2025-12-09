-- liquibase formatted sql
-- changeset HALO:1764324118873 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_export_to_excel.sql
-- sqlcl_snapshot src/database/halo/functions/gom_export_to_excel.sql:null:7e4b58e85740db6ce2500d82ba07701f30d712ab:create

create or replace function halo.gom_export_to_excel (
    v_region_id in number,
    v_page_id   in number
) return clob is

    v_v_val           varchar2(4000);
    v_n_val           number;
    v_d_val           date;
    v_ret             number;
    l_cur             number;
    d                 number;
    col_cnt           integer;
    f                 boolean;
    rec_tab           dbms_sql.desc_tab;
    col_num           number;
    v_excel           clob;
    v_tab_name        varchar2(100) := 'DATA';
    v_tab_name_config varchar2(100) := 'CONFIG';
    l_report          apex_ir.t_report;
begin
    if v_region_id is not null then
        begin
            l_report := apex_ir.get_report(
                p_page_id   => v_page_id,
                p_region_id => v_region_id,
                p_report_id => null
            );  -- Default to current session state report
        exception
            when others then  
           -- Failed to get report 
                null;
        end;
    end if;

    dbms_lob.createtemporary(v_excel, false); 
    /* Start workbook */
    dbms_lob.append(v_excel, '<?xml version="1.0"?>');
    dbms_lob.append(v_excel, '<ss:Workbook xmlns:ss="urn:schemas-microsoft-com:office:spreadsheet">');   
    
    /* Set Date style */
    dbms_lob.append(v_excel, '<ss:Styles>');
    dbms_lob.append(v_excel, '<ss:Style ss:ID="OracleDate">');
    dbms_lob.append(v_excel, '<ss:NumberFormat ss:Format="dd/mm/yyyy\ hh:mm:ss"/>');
    dbms_lob.append(v_excel, '</ss:Style>');
    dbms_lob.append(v_excel, '</ss:Styles>');
    dbms_lob.append(v_excel, '<ss:Worksheet ss:Name="'
                             || v_tab_name
                             || '">');
    dbms_lob.append(v_excel, '<ss:Table>');
   
   /* Run Query */
    l_cur := dbms_sql.open_cursor;
    
    -- parse the SQL statement

    dbms_sql.parse(l_cur, l_report.sql_query, dbms_sql.native);
    for i in 1..l_report.binds.count loop
        dbms_sql.bind_variable(
            c     => l_cur,
            name  => l_report.binds(i).name,
            value => l_report.binds(i).value
        );
    end loop; 
    
    -- start execution of the SQL statement
    d := dbms_sql.execute(l_cur);
    
    -- get a description of the returned columns
    dbms_sql.describe_columns(l_cur, col_cnt, rec_tab);
    
    -- bind variables to columns
    for j in 1..col_cnt loop
        case rec_tab(j).col_type
            when 1 then
                dbms_sql.define_column(l_cur, j, v_v_val, 4000);
            when 2 then
                dbms_sql.define_column(l_cur, j, v_n_val);
            when 12 then
                dbms_sql.define_column(l_cur, j, v_d_val);
            else
                dbms_sql.define_column(l_cur, j, v_v_val, 4000);
        end case;
    end loop;
    -- Output the column headers
    dbms_lob.append(v_excel, '<ss:Row>');
    for j in 1..col_cnt loop
        dbms_lob.append(v_excel, '<ss:Cell>');
        dbms_lob.append(v_excel,
                        '<ss:Data ss:Type="String">'
                        || rec_tab(j).col_name
                        || '</ss:Data>');

        dbms_lob.append(v_excel, '</ss:Cell>');
    end loop;

    dbms_lob.append(v_excel, '</ss:Row>');
    -- Output the data
    loop
        v_ret := dbms_sql.fetch_rows(l_cur);
        exit when v_ret = 0;
        dbms_lob.append(v_excel, '<ss:Row>');
        for j in 1..col_cnt loop
            case rec_tab(j).col_type
                when 1 then
                    dbms_sql.column_value(l_cur, j, v_v_val);
                    dbms_lob.append(v_excel, '<ss:Cell>');
                    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">'
                                             || v_v_val
                                             || '</ss:Data>');
                    dbms_lob.append(v_excel, '</ss:Cell>');
                when 2 then
                    dbms_sql.column_value(l_cur, j, v_n_val);
                    dbms_lob.append(v_excel, '<ss:Cell>');
                    dbms_lob.append(v_excel,
                                    '<ss:Data ss:Type="Number">'
                                    || to_char(v_n_val)
                                    || '</ss:Data>');
                    dbms_lob.append(v_excel, '</ss:Cell>');
                when 12 then
                    dbms_sql.column_value(l_cur, j, v_d_val);
                    dbms_lob.append(v_excel, '<ss:Cell ss:StyleID="OracleDate">');
                    dbms_lob.append(v_excel,
                                    '<ss:Data ss:Type="DateTime">'
                                    || to_char(v_d_val, 'YYYY-MM-DD"T"HH24:MI:SS')
                                    || '</ss:Data>');

                    dbms_lob.append(v_excel, '</ss:Cell>');
                else
                    dbms_sql.column_value(l_cur, j, v_v_val);
                    dbms_lob.append(v_excel, '<ss:Cell>');
                    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">'
                                             || v_v_val
                                             || '</ss:Data>');
                    dbms_lob.append(v_excel, '</ss:Cell>');
            end case;
        end loop;

        dbms_lob.append(v_excel, '</ss:Row>');
    end loop;

    dbms_sql.close_cursor(l_cur);
    /* End worksheet */
    dbms_lob.append(v_excel, '</ss:Table>');
    dbms_lob.append(v_excel, '</ss:Worksheet>');
    
    
    /* Add sheet with configuration data */

    dbms_lob.append(v_excel, '<ss:Worksheet ss:Name="'
                             || v_tab_name_config
                             || '">');
    dbms_lob.append(v_excel, '<ss:Table>');
   
    -- Output the column headers
    dbms_lob.append(v_excel, '<ss:Row>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">Report attribute</ss:Data>');
    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">Value</ss:Data>');
    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '</ss:Row>');
    
    -- Output the data
    dbms_lob.append(v_excel, '<ss:Row>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">Printed: </ss:Data>');
    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel,
                    '<ss:Data ss:Type="String">'
                    || to_char(current_date, 'DD-MON-YYYY HH24:MI:SS')
                    || ' by '
                    || v('APP_USER')
                    || '</ss:Data>');

    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '</ss:Row>');
    dbms_lob.append(v_excel, '<ss:Row>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">Page: </ss:Data>');
    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Cell>');
    dbms_lob.append(v_excel, '<ss:Data ss:Type="String">'
                             || v_page_id
                             || '</ss:Data>');
    dbms_lob.append(v_excel, '</ss:Cell>');
    dbms_lob.append(v_excel, '</ss:Row>');
    
    /* Describe report filters */
    for i in 1..l_report.binds.count loop
        dbms_lob.append(v_excel, '<ss:Row>');
        dbms_lob.append(v_excel, '<ss:Cell>');
        dbms_lob.append(v_excel,
                        '<ss:Data ss:Type="String">Filter '
                        || i
                        || ' ('
                        || l_report.binds(i).name
                        || ')</ss:Data>');

        dbms_lob.append(v_excel, '</ss:Cell>');
        dbms_lob.append(v_excel, '<ss:Cell>');
        dbms_lob.append(v_excel,
                        '<ss:Data ss:Type="String">'
                        || l_report.binds(i).value
                        || '</ss:Data>');

        dbms_lob.append(v_excel, '</ss:Cell>');
        dbms_lob.append(v_excel, '</ss:Row>');
    end loop; 
    
    
    
    /* End config. worksheet */
    dbms_lob.append(v_excel, '</ss:Table>');
    dbms_lob.append(v_excel, '</ss:Worksheet>');
   
    /* End workbook */
    dbms_lob.append(v_excel, '</ss:Workbook>');
    return v_excel;
end;
/

