-- liquibase formatted sql
-- changeset HALO:1764324914803 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_calculate_priority.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_calculate_priority.sql:null:11e56dc2e38015d0035d7f38cc5d4b2fd147a426:create

create or replace procedure halo.gom_calculate_priority (
    p_instance_id number default null,
    p_master_id   in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:           Calculate priority for cases where pririty rules are configured (Workflow configuration > Advanced > Priority Calculation).
  --                    Priority is only calculated for records in active workflow. Priority is not calculated if the user has manually overriden the priority field.
  -- Input/Output:      
  --                    p_instance_id: Workflow task instance. This is required if running the procedure as an automator. If not provided, all applicable priorities are calculated.
  --                    p_master_id: Can be provided for other calls where an individual case is to be prioritized. p_instance_id takes priority over master_id if both are provided.
  -- Changes:           1.0 2018-12-13, Created (PSP) HLP-26 
  --                    1.1 2022-02-18, PSP, Updated validation of Priority SQL  
  --                    1.2 2022-03-13, PSP, Updated to use the priority code list instead of gom_wf
  --                    1.3 2022-04-01, PSP, Added intermediate commit; Removed Auto-audit logging (this is handled by the backend audit processing)
  --                    1.4 2025-02-05, VK, Added a check to only do the update if the value differs from the existing one
  ------------------------------------------------ 
    l_master_id       number := nvl(
        gom_get_instance_master_id(p_instance_id),
        p_master_id
    );
    l_wf_id           number;
    l_system_switch   varchar2(100) := 'Case Priority';
    l_priority        number;
    l_prioritysql     varchar2(32000);
    l_err             number := 0;
    l_count           number := 0;
    l_committhreshold number := 1000;
begin
    if l_master_id is not null then
        -- Run priority on specific case only
        begin
            select
                master_wf_id
            into l_wf_id
            from
                gom_process_master
            where
                    current_revision = 1
                and master_id = l_master_id;

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CALCULATE_PRIORITY', 4,
                                         'ERROR: GOM_CALCULATE_PRIORITY: No workflow configured for case ' || l_master_id);

                return; -- Quit
        end;

        begin
            select
                lv_charval2
            into l_prioritysql
            from
                     gom_lv
                join gom_wf on gom_wf.wf_priority_sql = lv_numval1
            where
                wf_id = l_wf_id;

        exception
            when others then
                return; -- Quit, no priority is configured
        end;
        
        -- Check if a priority workflow SQL is configured
        if l_prioritysql is null then
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CALCULATE_PRIORITY', 4,
                                     'ERROR: GOM_CALCULATE_PRIORITY: No priority configured for workflow ID ' || l_wf_id);

            return; -- Quit
        end if;
        
        -- Validate SQL
        if instr(l_prioritysql, 'select ') = 0
        or instr(l_prioritysql, ';') > 0
        or instr(l_prioritysql, ':1') = 0
        or instr(l_prioritysql, ':2') = 0 then
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CALCULATE_PRIORITY', 4,
                                     'ERROR: GOM_CALCULATE_PRIORITY: The SQL for the priority calculation is invalid for workflow ID ' || l_wf_id
                                     );

            return; -- Quit
        end if;
        -- Run priority
        begin
            execute immediate l_prioritysql
            into l_priority
                using l_master_id, l_wf_id;
        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_CALCULATE_PRIORITY', 4,
                                         'ERROR: GOM_CALCULATE_PRIORITY - Unable to calculate priority for case '
                                         || l_master_id
                                         || '. '
                                         || sqlerrm
                                         || '.');

                return; -- Quit
        end;

        update gom_process_master
        set
            master_priority = l_priority
        where
                master_id = l_master_id
            and current_revision = 1
            and nvl(master_priority, -1) <> nvl(l_priority, -1);

        gom_process_master_aud_proc(l_master_id);
    else
        -- Run priority for all workflows where a priority configuration exists
        for rec in (
            select /*+ NO_STATEMENT_QUEUING */
                m.master_id,
                wf.wf_id,
                gom_lv.lv_charval2
            from
                     gom_process_master m
                join gom_wf wf
                join gom_lv on lv_refid = 193
                               and lv_numval1 = wf.wf_priority_sql on wf.wf_id = m.master_wf_id
                                                                      and nvl(m.master_priority_override, 0) = 0 -- Skip records where the user has manually overridden the priority
                                                                      and wf.wf_enabled = 1
                                                                      and wf.wf_priority_sql is not null
            where
                    m.current_revision = 1
            -- SQL validation
                and instr(gom_lv.lv_charval2, 'select ') = 1
                and instr(gom_lv.lv_charval2, ';') = 0
                and instr(gom_lv.lv_charval2, ':1') > 0
                and instr(gom_lv.lv_charval2, ':2') > 0
                and nvl(master_workflow_complete, 0) = 0
                and nvl(m.master_deactivated, 0) = 0
                and m.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
        ) loop
            
            -- Run priority
            begin
                l_count := l_count + 1;
                execute immediate rec.lv_charval2
                into l_priority
                    using rec.master_id,
                    rec.wf_id;
            exception
                when others then
                    l_err := l_err + 1;
                    continue; -- Skip and process next
            end;

            update gom_process_master
            set
                master_priority = l_priority
            where
                    master_id = rec.master_id
                and current_revision = 1
                and nvl(master_priority, -1) <> nvl(l_priority, -1);

            if mod(l_count, l_committhreshold) = 0 then
                commit;
            end if;
        end loop;
    end if;

    halo_db_logger.write_log('Core',
                             'HALO',
                             null,
                             'GOM_CALCULATE_PRIORITY',
                             4,
                             'INFO: GOM_CALCULATE_PRIORITY - Priority calculated. Record ID: '
                             || nvl(
                  to_char(l_master_id),
                  '[all records - Processed: Total: '
                  || l_count
                  || ' (Errors: '
                  || l_err
                  || ')]'
              ));

end;
/

