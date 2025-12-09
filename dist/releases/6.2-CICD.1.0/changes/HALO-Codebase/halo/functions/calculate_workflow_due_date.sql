-- liquibase formatted sql
-- changeset HALO:1764243444113 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\calculate_workflow_due_date.sql
-- sqlcl_snapshot src/database/halo/functions/calculate_workflow_due_date.sql:null:835201bc6c4194c31daf5d85c060484709ada986:create

create or replace function halo.calculate_workflow_due_date (
    p_master_id in number
) return date is 
------------------------------------------------ 
-- Purpose:            returns the overall workflow due date - based on default task days assignments
-- Input/Output:       p_master_id: ID of the record to calculate for
-- Version:            1.0, 13-04-2021
--                     2.0, 16-02-2022 Updated to resolve due date calc. error (JIRA HLP-751)
--                     3.0, 24-03-2022 PSP, to return immediately if not due date is calculated (general performance improvement, HALO 4.0)
--                     4.0, 11-07-2023 PSP, updated due to https://insife.atlassian.net/browse/HLP-5685 (auto-due date based on configuration)
--                     5.0, 21-02-2024 Aj, HLP-7749 - changed the order of days desc as we want to set the lowest number of days
--                     6.0  28-02-2024 VK, HLP-7331 - If workflow has no due date set, clear the due date
------------------------------------------------ 
    l_days              number := 0;
    l_created           date;
    l_due               date;
    l_query             varchar2(4000);
    l_querytable        varchar2(4000);
    l_querycol          varchar2(4000);
    l_autodueapplicable number := 0;
    l_autodueresult     number;
begin 

  -- Auto-due date based on config.
    begin
        for autodue in (
            select
                lv_numval2  wf,
                lv_numval3  dataelement,
                lv_numval4  days,
                lv_charval1 cond
            from
                gom_lv
            where
                    lv_refid = 5500
                and lv_numval2 = (
                    select
                        master_wf_id
                    from
                        gom_process_master
                    where
                            current_revision = 1
                        and master_id = p_master_id
                )
            order by
                lv_numval4 asc -- Highest first
        ) loop
            begin
                select
                    lv_charval5,
                    lv_charval6
                into
                    l_querytable,
                    l_querycol
                from
                    gom_lv
                where
                        lv_refid = 103
                    and lv_numval1 = autodue.dataelement;
     --   exception when others then continue;
            end;

            begin
                execute immediate 'select count(1) from '
                                  || l_querytable
                                  || ' where master_id = :mid and revision = :mrev and '
                                  || l_querycol
                                  || ' = :val'
                into l_autodueresult
                    using p_master_id, gom_current_prec_revision(p_master_id),
                    autodue.cond;

                if l_autodueresult > 0 then
                    l_autodueapplicable := 1; -- At least one config. available. Wait for ICSR case population to kick in - therefore we suppress default due calculations
                    l_days := autodue.days;
                    exit; -- Match found
                else
                    l_autodueresult := -5;
                end if;

       -- exception when others then continue;
            end;

        end loop; 
    --exception when others then null;
    end;

    if
        l_due is null
        and l_autodueapplicable = 0
    then -- Normal due date allocation

        begin
            select
                sum(nvl(wf_task_daysallocated, 0)),
                min(master_createtime)
            into
                l_days,
                l_created
            from
                     gom_wf_tasks
                join gom_process_master on master_wf_id = wf_id
                                           and current_revision = 1
                                           and master_id = p_master_id
            where
                nvl(wf_task_disabled, 0) = 0
            group by
                wf_id;

        exception
            when others then
                return null; -- No workflow - we do not calculate the due date
        end;

    end if;

    -- Calculate due date if any workflow task steps have a day allocation
    if l_days > 0 then
        l_due := nvl(l_created, current_timestamp) + l_days;
    else
        l_due := null;
    end if;

    return l_due;
end;
/

