-- liquibase formatted sql
-- changeset HALO:1764246522902 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_set_orgentity_id.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_set_orgentity_id.sql:null:487540b4c64fbaa85deb8f7a932c8723bb4e9297:create

create or replace procedure halo.gom_set_orgentity_id (
    p_instance_id number
) is
-- Purpose:         Automator which updates  master orgentity id based on reporter country code (c_2_r_3) 
-- Input/Output:      p_instance_id 
-- Changes:          1.0, 2024-04-11 Created (DH) 
--                   2.0, 2024-06-19 Still draft mode (not formally released). Updated to avoid errors when no territory can be found (PSP)
    v_master_id number := gom_get_instance_master_id(p_instance_id);
    v_orgentity number;
    v_revision  number := gom_current_prec_revision(v_master_id);
begin
    begin
        select
            gxt.gxt_master_id
        into v_orgentity
        from
                 gom_process_master gm
            join gom_process_master_x_territory gxt on gxt.gxt_master_id = gm.master_id
                                                       and gxt.gxt_revision = gm.revision
            join halo.view_territories          tt on gxt.gxt_territory_id = tt.territory_id
            join gom_e2br3_c_2_r                e2 on tt.iso2char = e2.c_2_r_3
        where
                gm.current_revision = 1
            and gm.master_deactivated = 0
            and gm.master_wf_id = 83
            and e2.master_id = v_master_id
            and e2.revision = v_revision
            and rownum = 1;

    exception
        when others then
            v_orgentity := null;
    end;

    if v_orgentity is not null then
        update gom_process_master
        set
            master_orgentity_id = v_orgentity
        where
                master_id = v_master_id
            and revision = v_revision;

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'Orgentity Id updated succesfully ',
            p_pending_jobs => null
        );

    else
        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 0,
            p_notes        => 'No updates made to the assigned organization (no mapping found for the case country). Proceeding.',
            p_pending_jobs => null
        );
    end if;

exception
    when others then
        gom_write_log('ERROR: Error in GOM_SET_ORGENTITY_ID: Parameters: Master Id: '
                      || v_master_id
                      || '. Error details: ' || substr(sqlerrm, 1, 2000));

        gom_update_task_notes(
            p_instance_id  => p_instance_id,
            p_flag         => 1,
            p_notes        => 'An unexpected error occurred when updating the orgentity id ' || sqlerrm,
            p_pending_jobs => null
        );

end;
/

