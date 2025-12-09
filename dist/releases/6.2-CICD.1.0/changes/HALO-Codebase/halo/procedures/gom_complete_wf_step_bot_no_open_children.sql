-- liquibase formatted sql
-- changeset HALO:1764246462863 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_complete_wf_step_bot_no_open_children.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_complete_wf_step_bot_no_open_children.sql:null:23e3633f841d06440525c30d525e5628e18c7dae:create

create or replace procedure halo.gom_complete_wf_step_bot_no_open_children (
    p_wf_task_instance_id in number
) is 
  ------------------------------------------------ 
  -- Purpose:           This is a wrapper for the function GOM_COMPLETE_WF_STEP. It has current date as completion date.
  --                    When there are no more open children of the workflow IDs listed in GOM_COMPLETE_WF_STEP_BOT_NO_OPEN_CHILDREN > Workflow IDs	then complete the record.
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Version:            1.0, 2021-05-01 
  -- Changes:            1.0, Created (PSP) 
  ------------------------------------------------ 
    l_master_id     number := gom_get_instance_master_id(p_wf_task_instance_id);
    l_open_children number;
    l_wf_ids        varchar2(1000) := gom_get_common_profile_value(
        parameter => 'GOM_COMPLETE_WF_STEP_BOT_NO_OPEN_CHILDREN',
        key       => 'Workflow IDs'
    );
begin
    if l_wf_ids is not null then
        select
            count(1)
        into l_open_children
        from
            gom_process_master
        where
                nvl(master_deactivated, 0) = 0
            and master_parent_id = l_master_id
            and current_revision = 1
            and nvl(master_approved_revision, 0) = 0
            and master_wf_id in (
                select
                    val id
                from
                    xmltable ( '/root/e/text()'
                            passing xmltype('<root><e>'
                                            || replace(l_wf_ids, ',', '</e><e>') || '</e></root>')
                        columns
                            val varchar2(10) path '/'
                    )
            );

    else
        l_open_children := 0;
    end if;

    if l_open_children = 0 then
        gom_complete_wf_step(p_wf_task_instance_id, current_date);
    end if;
end;
/

