-- liquibase formatted sql
-- changeset HALO:1764246457074 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_agr_org_linking.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_agr_org_linking.sql:null:2d2246b6cb27a79f318114c94811591036ea3836:create

create or replace procedure halo.gom_agr_org_linking /******************************************************************************************************************
File Name     : GOM_AGR_ORG_LINKING
Purpose       : To link Agreement and organisation link
Input         : master id
Change Log    : Sudarshan Hegde, 21-JUL-2022 Created Jira ID: HLP-1722, 
				Sudarshan Hegde  03-Aug-2022 HLP-1950
                Sudarshan Hegde,04-AUG-2022 Created Jira ID: HLP-1962
                Sudarshan Hegde,25-AUG-2022 Created Jira ID: HLP-2157
                Sudarshan Hegde,02-SEP-2022 Created Jira ID: HLP-2204
                Sudarshan Hegde,21-SEP-2022 Created Jira ID: HLP-2157
******************************************************************************************************************/ (
    p_wf_task_instance_id in number
) as

    p_master_id        number := gom_get_instance_master_id(p_wf_task_instance_id);
    v_errorstring      varchar2(4000);
    link_row_type      gom_agreement_x_org%rowtype := null;
    agr_row_type       gom_agreements%rowtype := null;
    v_comp_wf_id       integer;
    v_cnt_comp         number;
    v_cnt_master       number;
    v_imp_master_id    number;
    v_org_revision     number;
    v_master_id        number;
    v_cnt_imp_comp     number := 0;
    v_cnt_int_ext_comp number := 0;
    v_imp_comp_wf_id   integer;
    v_ext_comp_wf_id   integer;
    v_int_comp_wf_id   integer;
    v_link_id          number := 0;
    v_next_task        number := 0;
    v_ext_rec_exists   number := 0;
    wf_ext_name        varchar2(300) := '';
    wf_imp_name        varchar2(300) := '';
    wf_int_name        varchar2(300) := '';
begin
    begin
        select
            *
        into agr_row_type
        from
            gom_agreements
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Agreement data does not exist for master_id: '
                             || p_master_id
                             || '. p_wf_task_instance_id:'
                             || p_wf_task_instance_id
                             || '.'
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                     v_errorstring);
            return;
    end;

    begin
        wf_int_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'INTERNAL_WORKFLOW');
        select
            wf_id
        into v_int_comp_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_int_name);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Configuration missing. Could not find value for INTERNAL_WORKFLOW under parameter ORG_WORKFLOWS.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Configuration missing. Could not find value for INTERNAL_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                     v_errorstring);
            return;
    end;

    begin
        wf_ext_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'EXTERNAL_WORKFLOW');
        select
            wf_id
        into v_ext_comp_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_ext_name);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                     v_errorstring);
            return;
    end;

    begin
        wf_imp_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'IMPORTED_WORKFLOW');
        select
            wf_id
        into v_imp_comp_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_imp_name);

    exception
        when others then
            gom_update_task_notes(
                p_instance_id  => p_wf_task_instance_id,
                p_flag         => 1,
                p_notes        => 'Configuration missing. Could not find value for IMPORTED_WORKFLOW under parameter ORG_WORKFLOWS.',
                p_pending_jobs => 0
            );

            v_errorstring := 'Configuration missing. Could not find value for IMPORTED_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                     v_errorstring);
            return;
    end;

    v_ext_rec_exists := 0;
    if ( agr_row_type.company_id_list is not null
         or agr_row_type.agreement_owner is not null ) then
        for arg_rec in (
            select
                value,
                2 as num
            from
                json_table ( agr_row_type.company_id_list, '$[*]'
                    columns (
                        value path '$'
                    )
                )
            union all
            select
                to_char(agr_row_type.agreement_owner),
                1
            from
                dual
        ) loop
            v_cnt_comp := 0;
            v_cnt_imp_comp := 0;
            v_next_task := 0;
            v_cnt_int_ext_comp := 0;
            select
                count(*)
            into v_cnt_int_ext_comp
            from
                gom_process_master
            where
                    source_system_ref = arg_rec.value
                and master_wf_id in ( v_ext_comp_wf_id, v_int_comp_wf_id )
                and current_revision = 1;

            select
                count(*)
            into v_cnt_imp_comp
            from
                gom_process_master
            where
                    source_system_ref = arg_rec.value
                and master_wf_id = v_imp_comp_wf_id
                and current_revision = 1;

            if ( v_cnt_int_ext_comp > 0 ) then
                select
                    count(*)
                into v_cnt_master
                from
                    gom_process_master
                where
                        source_system_ref = arg_rec.value
                    and master_wf_id in ( v_ext_comp_wf_id, v_int_comp_wf_id )
                    and current_revision = 1;

                if ( v_cnt_master > 0 ) then
                    select
                        master_id
                    into v_master_id
                    from
                        gom_process_master
                    where
                            source_system_ref = arg_rec.value
                        and master_wf_id in ( v_ext_comp_wf_id, v_int_comp_wf_id )
                        and current_revision = 1
                        and rownum = 1;

                    select
                        count(*)
                    into v_cnt_comp
                    from
                        gom_orgentities
                    where
                            orgentities_id = v_master_id
                        and current_revision = 1;

                    if ( v_cnt_comp > 0 ) then
                        select
                            revision
                        into v_org_revision
                        from
                            gom_orgentities
                        where
                                orgentities_id = v_master_id
                            and current_revision = 1;

                    end if;

                    link_row_type.agreement_master_id := agr_row_type.master_id;
                    link_row_type.orgentity_id := v_master_id;
                    link_row_type.relation :=
                        case
                            when arg_rec.num = 1 then
                                'Agreement owner'
                            else
                                'Agreement participant'
                        end;
                    link_row_type.agreement_revision := agr_row_type.revision;
                    begin
                        gom_insert_gom_agreement_x_org(
                            p_agr_master_id => link_row_type.agreement_master_id,
                            p_agr_revision  => link_row_type.agreement_revision,
                            p_orgentity_id  => link_row_type.orgentity_id,
                            p_relation      => link_row_type.relation
                        );

                        master.link_record(
                            p_master_id        => link_row_type.orgentity_id,
                            p_revision         => v_org_revision,
                            p_linked_master_id => link_row_type.agreement_master_id,
                            p_link_type_id     => 4,
                            p_reason           => link_row_type.relation
                        );

                        begin
                            if ( v_ext_rec_exists = 0 ) then
                                select
                                    count(1)
                                into v_ext_rec_exists
                                from
                                    gom_process_master
                                where
                                        master_id = v_master_id
                                    and master_wf_id = v_ext_comp_wf_id;

                                if ( v_ext_rec_exists > 0 ) then
                                    update gom_process_master
                                    set
                                        master_parent_id = v_master_id
                                    where
                                        master_id = p_master_id;

                                end if;

                            end if;
                        exception
                            when others then
                                gom_update_task_notes(
                                    p_instance_id  => p_wf_task_instance_id,
                                    p_flag         => 1,
                                    p_notes        => 'Cound not link to external organization, error occured.',
                                    p_pending_jobs => 0
                                );

                                v_errorstring := 'Agreement master ID: '
                                                 || agr_row_type.master_id
                                                 || '. Company master Id :'
                                                 || v_master_id
                                                 || '. '
                                                 || sqlerrm
                                                 || chr(13)
                                                 || chr(10)
                                                 || dbms_utility.format_error_backtrace();

                                halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                                         v_errorstring);
                        end;

                    exception
                        when others then
                            gom_update_task_notes(
                                p_instance_id  => p_wf_task_instance_id,
                                p_flag         => 1,
                                p_notes        => 'Cound not link Argeement linking with owner and participant organisation, error occured.'
                                ,
                                p_pending_jobs => 0
                            );

                            v_errorstring := 'Agreement master ID: '
                                             || agr_row_type.master_id
                                             || '. Int Company master Id :'
                                             || v_master_id
                                             || '. '
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                                     v_errorstring);
                    end;

                end if;

            elsif ( v_cnt_imp_comp > 0 ) then
                begin
                    select
                        master_id,
                        revision
                    into
                        v_imp_master_id,
                        v_org_revision
                    from
                        gom_process_master
                    where
                            source_system_ref = arg_rec.value
                        and master_wf_id = v_imp_comp_wf_id
                        and current_revision = 1;

                exception
                    when others then
                        v_errorstring := 'Error Fetching Imported master id; SOURCE_SYSTEM_REF: '
                                         || arg_rec.value
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                                 v_errorstring);
                        raise;
                end;

                v_next_task := gom_get_first_wf_task_id(v_ext_comp_wf_id);
                gom_change_workflow(v_imp_master_id, 'Organisation link to argreement, Moving imported companies to external', v_ext_comp_wf_id
                , v_next_task);
                link_row_type.agreement_master_id := agr_row_type.master_id;
                link_row_type.orgentity_id := v_imp_master_id;
                link_row_type.relation :=
                    case
                        when arg_rec.num = 1 then
                            'Agreement owner'
                        else
                            'Agreement participant'
                    end;
                link_row_type.agreement_revision := agr_row_type.revision;
                begin
                    gom_insert_gom_agreement_x_org(
                        p_agr_master_id => link_row_type.agreement_master_id,
                        p_agr_revision  => link_row_type.agreement_revision,
                        p_orgentity_id  => link_row_type.orgentity_id,
                        p_relation      => link_row_type.relation
                    );

                    master.link_record(
                        p_master_id        => link_row_type.orgentity_id,
                        p_revision         => v_org_revision,
                        p_linked_master_id => link_row_type.agreement_master_id,
                        p_link_type_id     => 4,
                        p_reason           => link_row_type.relation
                    );

                    update gom_process_master
                    set
                        master_parent_id = v_imp_master_id
                    where
                        master_id = p_master_id;

                exception
                    when others then
                        gom_update_task_notes(
                            p_instance_id  => p_wf_task_instance_id,
                            p_flag         => 1,
                            p_notes        => 'Could not link Argeement linking with owner and participant organisation, error occured.'
                            ,
                            p_pending_jobs => 0
                        );

                        v_errorstring := 'Agreement master ID: '
                                         || agr_row_type.master_id
                                         || '. Imported Company master Id :'
                                         || v_imp_master_id
                                         || '. '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                                 v_errorstring);
                end;

            end if;

        end loop;

        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'Argeement linking with owner and participant organisation is complete.',
            p_pending_jobs => 0
        );

    else
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 0,
            p_notes        => 'There were no organisation to link with Argeement.',
            p_pending_jobs => 0
        );
    end if;
    -- Complete workflow step
    --GOM_COMPLETE_WF_STEP(p_wf_task_instance_id, CURRENT_DATE);
exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 2000);
        gom_update_task_notes(
            p_instance_id  => p_wf_task_instance_id,
            p_flag         => 1,
            p_notes        => 'Cound not link Argeement linking with owner and participant organisation, error occured.',
            p_pending_jobs => 0
        );

        halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_ORG_LINKING', 4,
                                 v_errorstring);
        halo_db_logger.write_log('AGREEMENT',
                                 'HALO',
                                 'AGREEMENT',
                                 'GOM_AGR_ORG_LINKING',
                                 4,
                                 dbms_utility.format_error_backtrace());

end gom_agr_org_linking;
/

