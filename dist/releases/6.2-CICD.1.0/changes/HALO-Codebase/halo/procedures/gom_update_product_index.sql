-- liquibase formatted sql
-- changeset HALO:1764246554226 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_update_product_index.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_update_product_index.sql:null:b4a47ebe1b1bdbcd7d8960d27bf10f43d95b611e:create

create or replace procedure halo.gom_update_product_index (
    p_wf_task_instance_id in number,
    p_master_id           in number default null
) is 
  ------------------------------------------------ 
  -- Purpose:           Calls the required package to update the product index when a product is updated.
  --                    DEPRECATED.  DO NOT USE!  Call the relevant procedure for the entity type and action.
  -- Input/Output:      p_wf_task_instance_id: Task instance to complete 
  -- Changes:           1.0, 2022-05-20 Created (PSP) 
  ------------------------------------------------ 

    l_master_id number := nvl(p_master_id,
                              gom_get_instance_master_id(p_wf_task_instance_id));
begin
    event_management.product_created(
        p_master_id => l_master_id,
        p_revision  => gom_current_prec_revision(l_master_id)
    );
    gom_update_task_notes(
        p_instance_id  => p_wf_task_instance_id,
        p_flag         => 0,
        p_notes        => 'Product index updated',
        p_pending_jobs => 0
    );

    gom_complete_wf_step_bot(p_wf_task_instance_id);
exception
    when others then
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Product index update failed',
            p_pending_jobs => 0
        );
end;
/

