-- liquibase formatted sql
-- changeset HALO:1764324609159 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_schedule_execute.sql
-- sqlcl_snapshot src/database/halo/functions/gom_schedule_execute.sql:null:070cd8ba4c41aafa59694dec5210b7e09b8a4498:create

create or replace function halo.gom_schedule_execute (
    p_schedule_start_date     in date,
    p_schedule_end_date       in date,
    p_schedule_monthly        in varchar2,
    p_schedule_daily          in varchar2,
    p_schedule_yearly         in varchar2,
    p_schedule_core_process   in number,
    p_schedule_wf_id          in number,
    p_schedule_territory      in varchar2,
    p_schedule_id             number,
    p_orgentity_id            number,
    p_product_id              number,
    p_study_id                number,
    p_schedule_monthly_select varchar2,
    p_parent_id               number,
    p_periodicity             number,
    p_final_days              number,
    p_process_record_id       number,
    p_schedule_wf_task_id     number default null
) return number is 
------------------------------------------------ 
-- Purpose:            Creates schedule instances by calling GOM_SCHEDULE_CREATE_TASK 
-- Input/Output:       p_schedule_[...] parameters: Various attributes of scheduler configuration 
-- Version:            1.0, 2018-02-03 (PSP) Created 
--                     2.0, 2019-09-21 (PSP) Added support for parent id. Added support for periodicity and final schedule instance 
--                     3.0, 2022-07-27 (PSP): Added p_schedule_wf_task_id JIRA HLP-https://insife.atlassian.net/browse/HLP-693  
--                     4.0, 2023-01-22 PSP: Updated to populate record content start- and stop dates, consolidated logic on periodicity vs. specific day/month/year schedule config (https://insife.atlassian.net/browse/HLP-3563) 
--                     5.0, 2024-01-29 PSP: HLP-6713, updated periodicity logic to use the day/month configurations of codelist 81.
------------------------------------------------  
    counter                    number;
    territory                  number;
    eval_date                  timestamp;
    dayspan                    number;
    task_create                varchar2(2000);
    periodicity_days           number;
    periodicity_months         number;
    final_schedule             timestamp;
    diff                       number;
    mod_diff                   number;
    l_record_update_delay_days number;
    l_record_update_period     number;
    l_record_end_date_only     number;
begin 

   -- Cleanup existing, schedule instances 
    delete from gom_schedule_instances
    where
            schedule_id = p_schedule_id
        and schedule_instance_actual_date is null; -- Clean away non-executed schedules 
    dayspan := nvl(p_schedule_end_date, p_schedule_start_date) - p_schedule_start_date;
    if p_periodicity is not null then
        begin
            select
                lv_numval2,
                lv_numval3
            into
                periodicity_days,
                periodicity_months
            from
                gom_lv
            where
                    lv_refid = 81
                and lv_numval1 = p_periodicity;

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_SCHEDULE_EXECUTE', 4,
                                         'Error setting up schedule instances for '
                                         || p_schedule_id
                                         || '. '
                                         || sqlerrm);
        end;
    end if; 

   -----------------------------
   -- Create final schedule instance x days after the end date 
   -----------------------------
    if
        p_schedule_end_date is not null
        and p_final_days is not null
    then
        final_schedule := p_schedule_end_date + p_final_days;
        if p_schedule_territory is not null then
            for territory in (
                select
                    terr_id
                from
                    (
                        select
                            regexp_substr(p_schedule_territory, '[^:]+', 1, level) terr_id
                        from
                            dual
                        connect by
                            level < 200
                    )
                where
                    terr_id is not null
            ) -- OBS: Limit to 200 countries 
             loop
                task_create := gom_schedule_create_task(final_schedule, p_schedule_wf_id, null, null, p_schedule_id,
                                                        null, to_number(territory.terr_id), p_orgentity_id, p_product_id, p_study_id,
                                                        p_parent_id, p_process_record_id, p_schedule_wf_task_id);
            end loop;

        else
            task_create := gom_schedule_create_task(final_schedule, p_schedule_wf_id, null, null, p_schedule_id,
                                                    null, null, p_orgentity_id, p_product_id, p_study_id,
                                                    p_parent_id, p_process_record_id, p_schedule_wf_task_id);
        end if;

    end if; 

   -----------------------------
   -- Build schedule instances based on periodicity (every year/month etc.)
   -----------------------------

    if
        dayspan > 0
        and p_schedule_id is not null
    then
        counter := counter + 1;
        eval_date := p_schedule_start_date;
        while eval_date <= p_schedule_end_date loop
            if p_schedule_territory is not null then
                for territory in (
                    select
                        terr_id
                    from
                        (
                            select
                                regexp_substr(p_schedule_territory, '[^:]+', 1, level) terr_id
                            from
                                dual
                            connect by
                                level < 200
                        )
                    where
                        terr_id is not null
                ) -- OBS: Limit to 200 countries 
                 loop
                    task_create := gom_schedule_create_task(eval_date, p_schedule_wf_id, null, null, p_schedule_id,
                                                            null, to_number(territory.terr_id), p_orgentity_id, p_product_id, p_study_id
                                                            ,
                                                            p_parent_id, p_process_record_id, p_schedule_wf_task_id);
                end loop;
            else
                task_create := gom_schedule_create_task(eval_date, p_schedule_wf_id, null, null, p_schedule_id,
                                                        null, null, p_orgentity_id, p_product_id, p_study_id,
                                                        p_parent_id, p_process_record_id, p_schedule_wf_task_id);
            end if;

            if periodicity_days > 0 then
                eval_date := eval_date + periodicity_days;
            elsif periodicity_months > 0 then
                eval_date := add_months(eval_date, periodicity_months);
            end if;

            counter := counter + 1;
        end loop;

    end if;

    begin
        select
            nvl(lv_numval2, 0),
            nvl(lv_numval1, 0),
            nvl(lv_numval3, 0)
        into
            l_record_update_delay_days,
            l_record_update_period,
            l_record_end_date_only
        from
            gom_schedule
            left join gom_lv on lv_numval1 = record_update_period
                                and lv_refid = 931
        where
                schedule_id = p_schedule_id
            and rownum = 1;

    exception
        when others then
            l_record_update_period := 0;
    end;
    
    ----------------------------------------------
    -- Match to previous scheduling period
    ----------------------------------------------
    if
        l_record_update_delay_days = 0
        and l_record_end_date_only = 0
    then
        update gom_schedule_instances c
        set
            c.record_content_end_date = c.schedule_instance_date - 1,
            c.record_content_start_date = (
                select
                    max(prev.schedule_instance_date)
                from
                    gom_schedule_instances prev
                where
                        prev.schedule_id = p_schedule_id
                    and prev.schedule_instance_date < c.schedule_instance_date
            )
        where
            c.schedule_id = p_schedule_id;            
    
    /* ONLY STOP DATE */
    elsif
        l_record_update_delay_days = 0
        and l_record_end_date_only = 1
    then
        update gom_schedule_instances c
        set
            c.record_content_end_date = c.schedule_instance_date - 1,
            c.record_content_start_date = p_schedule_start_date
        where
            c.schedule_id = p_schedule_id;            
        
    /* Delayed start */
    elsif
        l_record_update_delay_days > 0
        and l_record_end_date_only = 0
    then
        update gom_schedule_instances c
        set
            c.record_content_end_date = c.schedule_instance_date - 1 - l_record_update_delay_days,
            c.record_content_start_date = (
                select
                    max(prev.schedule_instance_date) - l_record_update_delay_days
                from
                    gom_schedule_instances prev
                where
                        prev.schedule_id = p_schedule_id
                    and prev.schedule_instance_date - l_record_update_delay_days < c.schedule_instance_date - l_record_update_delay_days
            )
        where
            c.schedule_id = p_schedule_id;
        
    /* Delayed start - ONLY STOP DATE */
    elsif
        l_record_update_delay_days > 0
        and l_record_end_date_only = 1
    then
        update gom_schedule_instances c
        set
            c.record_content_end_date = c.schedule_instance_date - 1 - l_record_update_delay_days,
            c.record_content_start_date = p_schedule_start_date
        where
            c.schedule_id = p_schedule_id;

    end if;

     -- Calc. start of first occurence (if blank)
    update gom_schedule_instances c
    set
        c.record_content_start_date = add_months(record_content_end_date,
                                                 (-1) * nvl(periodicity_months, 0)) + 1 - nvl(periodicity_days, 0)
    where
            c.schedule_id = p_schedule_id
        and c.record_content_start_date is null;

    return null;
end;
/

