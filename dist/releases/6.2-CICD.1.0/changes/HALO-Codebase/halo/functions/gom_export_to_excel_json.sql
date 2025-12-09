-- liquibase formatted sql
-- changeset HALO:1764324118986 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_export_to_excel_json.sql
-- sqlcl_snapshot src/database/halo/functions/gom_export_to_excel_json.sql:null:fa52df1df28a9ed1f750ad2b84ee5e083c8907ba:create

create or replace function halo.gom_export_to_excel_json (
    v_region_id in number,
    v_page_id   in number
) return clob is

    v_v_val  varchar2(4000);
    v_n_val  number;
    v_d_val  date;
    v_ret    number;
    l_cur    number;
    d        number;
    col_cnt  integer;
    f        boolean;
    rec_tab  dbms_sql.desc_tab;
    col_num  number;
    v_json   clob;
--    v_tab_name  VARCHAR2(100) := 'DATA';
--    v_tab_name_config VARCHAR2(100) := 'CONFIG';
    l_report apex_ir.t_report;
--    l_region_id NUMBER; 
--    l_report_id  NUMBER;  
--    l_result CLOB; 
--    description_tab   dbms_sql.desc_tab; 
--    l_col_count       number;   
--    l_cols            varchar2(4000); 
--    l_bindVars        varchar2(4000);     
begin
    if v_region_id is not null then
        begin
            l_report := apex_ir.get_report(
                p_page_id   => v_page_id,
                p_region_id => v_region_id,
                p_report_id => null
            );

        exception
            when others then
		  -- failed to get report
                null;
        end;
    end if;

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
  -- start execution of SQL statement and get column details
    d := dbms_sql.execute(l_cur);
    dbms_sql.describe_columns(l_cur, col_cnt, rec_tab);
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
  -- Initialize json object for output
    apex_json.initialize_clob_output;
    apex_json.open_object;
    apex_json.open_array('DATA');
       
  -- Get column names
    apex_json.open_object;
    for i in 1..col_cnt loop
        apex_json.write('col' || to_char(i),
                        rec_tab(i).col_name);
    end loop;

    apex_json.close_object;
    loop
        v_ret := dbms_sql.fetch_rows(l_cur);
        exit when v_ret = 0;
        apex_json.open_object;
        for j in 1..col_cnt loop
--      IF rec_tab(j).col_null_ok THEN
--          APEX_JSON.WRITE('col' || TO_CHAR(j), ' ');
--      ELSE
            case rec_tab(j).col_type
                when 1 then
                    dbms_sql.column_value(l_cur, j, v_v_val);
                    apex_json.write('col' || to_char(j),
                                    v_v_val || ' ');
                when 2 then
                    dbms_sql.column_value(l_cur, j, v_n_val);
                    apex_json.write('col' || to_char(j),
                                    v_n_val || ' ');
                when 12 then
                    dbms_sql.column_value(l_cur, j, v_d_val);
                    apex_json.write('col' || to_char(j),
                                    v_d_val || ' ');
                else
                    dbms_sql.column_value(l_cur, j, v_v_val);
                    apex_json.write('col' || to_char(j),
                                    v_v_val || ' ');
            end case;
--    END IF;
        end loop;

        apex_json.close_object;
    end loop;

    dbms_sql.close_cursor(l_cur);
    apex_json.close_array;
    apex_json.close_object;
    v_json := apex_json.get_clob_output;
    return v_json;
end;
/

