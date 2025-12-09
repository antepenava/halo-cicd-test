-- liquibase formatted sql
-- changeset HALO:1764243468487 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_ir_sql.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_ir_sql.sql:null:da65db960f99cece1ae7f0a3d6c38e16a616a5fc:create

create or replace function halo.gom_get_ir_sql (
    p_page_id              in number,
    p_region_name          in varchar2,
    p_report_name          in varchar2 default null,
    p_keep_session_filters in number default 0,
    p_app_id               in number default 100
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the sql of an APEX Interactive report  
-- Input/Output:        
    -- page_id:         Page ID (location of the IR Report) 
    -- region_name:     Name of the region containing the IR Report 
    -- report_name:     Name of the specific report instance to use.
-- Version:            1.0, 2023-11-17 (JD)
------------------------------------------------ 
    l_report    apex_ir.t_report;
    l_region_id number;
    l_report_id number;
    l_sql       varchar2(32767);
    l_quote     varchar2(10);
    v_from      number;
    v_labels    varchar2(32767);
begin  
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
            and application_id = p_app_id
            and source_type = 'Interactive Report';

    end;  
    -- Verify that report exist - if not, then default to null 
    if p_report_name is not null then
        begin
            select
                report_id
            into l_report_id
            from
                apex_application_page_ir_rpt
            where
                    region_id = l_region_id
                and page_id = p_page_id
                and application_id = p_app_id
                and report_name = p_report_name
                and status = 'PUBLIC'
                and report_type = 'PUBLIC';

        exception
            when no_data_found then
                null;
        end;

    else
        begin
            select
                report_id
            into l_report_id
            from
                apex_application_page_ir_rpt
            where
                    region_id = l_region_id
                and page_id = p_page_id
                and application_id = p_app_id
                and status = 'PUBLIC'
                and report_type = 'PRIMARY_DEFAULT';

        exception
            when no_data_found then
                null;
        end;
    end if;

    if l_report_id is not null then
        begin
            if p_keep_session_filters = 0 then
                apex_ir.reset_report(
                    p_page_id   => p_page_id,
                    p_region_id => l_region_id,
                    p_report_id => l_report_id
                );
            end if;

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
            l_sql := replace(l_sql,
                             ':'
                             || lower(l_report.binds(i).name),
                             ' '
                             || l_quote
                             || l_report.binds(i).value
                             || l_quote); --to replace binds with capital letters (e.g. :P269_RUN_MASTER_ID)
            l_sql := replace(l_sql,
                             ':'
                             || l_report.binds(i).name,
                             ' '
                             || l_quote
                             || l_report.binds(i).value
                             || l_quote); --to replace binds from report filters (e.g.:apex$f1)
        end loop;

        v_from := instr(
            upper(l_sql),
            'FROM',
            1,
            2
        );
        v_labels := substr(l_sql, 1, v_from);
        for b in (
            select
                *
            from
                apex_application_page_ir_col
            where
                    application_id = 100
                and page_id = p_page_id
                and region_id = l_region_id
            order by
                display_order
        ) loop
            v_labels := replace(v_labels, '"'
                                          || b.column_alias
                                          || '"', '"'
                                                  || b.column_alias
                                                  || '" "'
                                                  || b.report_label
                                                  || '"');
        end loop;

        l_sql := v_labels
                 || substr(l_sql, v_from + 1);
    end if;

    return l_sql;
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

