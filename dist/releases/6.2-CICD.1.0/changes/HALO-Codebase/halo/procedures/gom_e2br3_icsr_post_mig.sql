-- liquibase formatted sql
-- changeset HALO:1764324929252 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_post_mig.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_post_mig.sql:null:3080390b818a851632a23abe94d5b7f0c06fcb28:create

create or replace procedure halo.gom_e2br3_icsr_post_mig (
    p_master_id in number
) as

    v_errorstring           varchar2(2000);
    v_max_revision          number;
    v_max_approved_revision number;
    v_instance_id_out       number;
    v_wf_id                 number;
    v_wf_task_id            number;
begin
	/*Duplicate case linking*/
    begin
        insert into gom_process_master_linked_records (
            master_id,
            revision,
            linked_master_id,
            link_type_id,
            reason
        )
            select
                child1.child_id           as master_id,
                child1.child_revision     as revision,
                child2.child_id           as linked_master_id,
                2                         as link_type_id,
                'Migrated duplicate case' as reason
            from
                     gom_process_child child1
                join gom_process_child child2 on child1.child_num_1 = child2.child_num_2
            where
                child1.child_id = p_master_id;

    exception
        when others then
            v_errorstring := substr(sqlerrm, 1, 1000);
            gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_DATA_INSERT_CALL_MIGRATION', 'Master ID: '
                                                                                                      || p_master_id
                                                                                                      || '. '
                                                                                                      || v_errorstring, 'NA');

    end;
	/*setting GOM_PROCESS_MASTER flags*/
    select
        max(revision)
    into v_max_revision
    from
        gom_process_master
    where
        master_id = p_master_id;

    select
        max(revision)
    into v_max_approved_revision
    from
        gom_process_master
    where
            master_id = p_master_id
        and master_workflow_complete = 1;

    update gom_process_master
    set
        current_revision =
            case
                when revision = v_max_revision then
                    1
                else
                    0
            end,
        master_approved_revision =
            case
                when revision = v_max_approved_revision then
                    1
                else
                    0
            end
    where
        master_id = p_master_id;

    select
        master_wf_id
    into v_wf_id
    from
        gom_process_master
    where
            master_id = p_master_id
        and revision = v_max_revision;

    select
        lv_charval2
    into v_wf_task_id
    from
        gom_lv
    where
            lv_refid = 45
        and upper(lv_charval1) = 'MEDICINE INTAKE WORKFLOW ROUTING'
        and lv_charval3 = 'DEFAULT';
   
	--TAGGING OF ICSR CASES
    begin
        gom_execute_tags(p_master_id, v_wf_task_id);
    exception
        when others then
            v_errorstring := substr(sqlerrm, 1, 1000);
            gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_POST_MIG', 'Master ID: '
                                                                                    || p_master_id
                                                                                    || '. '
                                                                                    || v_errorstring, 'ICSR TAGGING FAILED');

    end;
	
	--CREATE NEW TASK FOR INTAKE CASES
    begin
        if v_wf_id = 1882 then
            sdb_wf_new_task_instance(
                task_id           => v_wf_task_id, --2881,--Intake 
                workflow_id       => 1882,--ICSR intake
                processrecord_id  => p_master_id,
                prec_revision     => v_max_revision,
                origin_id         => null,
                notes             => 'Migrated case',
                v_instance_id_out => v_instance_id_out
            );

        end if;
    exception
        when others then
            v_errorstring := substr(sqlerrm, 1, 1000);
            gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_POST_MIG', 'Master ID: '
                                                                                    || p_master_id
                                                                                    || '. '
                                                                                    || v_errorstring, 'CREATE NEW TASK FOR INTAKE CASES'
                                                                                    );

    end;

exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_POST_MIG', 'Master ID: '
                                                                                || p_master_id
                                                                                || '. '
                                                                                || v_errorstring, 'GENERIC ERROR');

end gom_e2br3_icsr_post_mig;
/

