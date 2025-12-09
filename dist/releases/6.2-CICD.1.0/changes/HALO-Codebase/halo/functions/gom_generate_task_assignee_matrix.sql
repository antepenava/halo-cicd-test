-- liquibase formatted sql
-- changeset HALO:1764324123481 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_task_assignee_matrix.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_task_assignee_matrix.sql:null:56f4f74b7a86bb1c592d3956a99fe8d3435c411c:create

create or replace function halo.gom_generate_task_assignee_matrix return clob is

    html_string clob;
    header_row  number;
    checked     varchar2(1);
    cursor tasks is
    select
        workflow,
        task,
        assignee
    from
        view_workflow_task_configuration_overview
    where
        "ASSOCIATED CORE PROCESS" in ( 'Entities and agreements', 'Data collection programs', 'Requirements intelligence' )
    order by
        workflow,
        task asc;

    cursor assignees is
    select distinct
        assignee
    from
        view_workflow_task_configuration_overview
    where
        "ASSOCIATED CORE PROCESS" in ( 'Entities and agreements', 'Data collection programs', 'Requirements intelligence' );

begin
    header_row := 1;
    html_string := ''; 
 
     -- Generate header 
    html_string := html_string || '<tr>';
    for process_rec in tasks loop
        if header_row = 1 then
            html_string := html_string || '<th class="a-IRR-header">Workflow</th><th class="a-IRR-header">Task</th>';
        end if;
        for assignee in assignees loop
            if header_row = 1 then
                html_string := html_string
                               || '<th class="a-IRR-header">'
                               || assignee.assignee
                               || '</th>';
            end if;
        end loop;

        header_row := 0;
    end loop;

    html_string := html_string || '</tr>'; 
     -- Content 
    for process_rec in tasks loop
        html_string := html_string
                       || to_clob('<td nowrap>'
                                  || process_rec.workflow
                                  || '</td><td nowrap>'
                                  || process_rec.task || '</td>');

        for assignee in assignees loop
            if process_rec.assignee = assignee.assignee then
                checked := 'X';
            else
                checked := '-';
            end if;

            html_string := html_string
                           || to_clob('<td style="text-align:center">'
                                      || checked || '</td>');
        end loop;

        html_string := html_string || '</tr>';
    end loop;

    html_string := '<table width="100%">'
                   || html_string
                   || '</table><p></p>';
    return html_string;
end;
/

