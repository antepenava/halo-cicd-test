-- liquibase formatted sql
-- changeset HALO:1764246456636 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_agr_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_agr_data_insert_call.sql:null:4598437b7c9e7affb4a7a384c30f0da81a0a4040:create

create or replace procedure halo.gom_agr_data_insert_call /******************************************************************************************************************
File Name     : GOM_AGR_DATA_INSERT_CALL
Purpose       : To import Agreement JSON data to HALO
Input         : JSON Format data
Change Log    : Praveen Gupta,  05-JUL-2022 Created HLP-1722,
				Sudarshan Hegde 03-Aug-2022 HLP-1950,
				Sudarshan Hegde,04-AUG-2022 Created Jira ID: HLP-1962,HLP-1986
                Sudarshan Hegde,24-AUG-2022 Created Jira ID: HLP-2145
                Sudarshan Hegde,25-AUG-2022 Created Jira ID: HLP-2157
                Sudarshan Hegde,02-SEP-2022 Created Jira ID: HLP-2199
                Sudarshan Hegde,10-NOV-2022 Created Jira ID: HLP-2765 - Current task issue fixed
				Sudarshan Hegde,1-Mar-NOV-2022 Created Jira ID: HLP-2621 - issue fixed
******************************************************************************************************************/ (
    p_json_text in clob,
    p_response  out clob
) as

    v_json_text               clob;
    l_status                  clob;
    v_master_id               number;
    v_errorstring             varchar2(2000);
    l_wf_id                   integer;
    l_id_exists               integer;
    l_pv_clause_wf_id         integer;
    l_pv_agreement_wf_id      integer;
    v_is_pv_agrmnt            number := 0;
    v_existing_master_id      number := 0;
    v_revision                number := 0;
    v_agr_revision            number := 0;
    v_counter                 number := 0;
    v_arg_type_id             number := 0;
    v_arg_owner_master_id     number := 0;
    v_wf_task_instance_taskid number := 0;
    v_is_new_agr_record       number := 0;
    v_current_task_id         number := 0;
    v_next_task_id            number := 0;
    v_is_wf_complete          number := 0;
    v_metadata_count          number := 0;
    v_wf_task_id              number := null;
    v_agr_type_com_sep        varchar2(2000) := null;
    input_validation_ex exception;
    wf_agr_name               varchar2(300) := '';
    wf_pv_clause_name         varchar2(300) := '';
    pv_clause_agrtype_name    varchar2(300) := '';
    pragma exception_init ( input_validation_ex, -20001 );
begin
    v_json_text := p_json_text;
    halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 2,
                             'INCOMING JSON: ' || v_json_text);

    begin
        wf_agr_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'AGREEMENT_WORKFLOW');
        select
            wf_id
        into l_pv_agreement_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_agr_name);

    exception
        when others then
            v_errorstring := 'Configuration missing. Could not find value for AGREEMENT_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                     v_errorstring);
            raise;
    end;

    begin
        wf_pv_clause_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'PV_CLAUSE_WORKFLOW');
        select
            wf_id
        into l_pv_clause_wf_id
        from
            gom_wf
        where
            upper(wf_name) = upper(wf_pv_clause_name);

    exception
        when others then
            v_errorstring := 'Configuration missing. Could not find value for PV_CLAUSE_WORKFLOW under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                     v_errorstring);
            raise;
    end;

    begin
        pv_clause_agrtype_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'PV_CLAUSE_AGRTYPE_NAME');
    exception
        when others then
            v_errorstring := 'Configuration missing. Could not find value for PV_CLAUSE_AGRTYPE_NAME under parameter ORG_WORKFLOWS. '
                             || sqlerrm
                             || chr(13)
                             || chr(10)
                             || dbms_utility.format_error_backtrace();

            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                     v_errorstring);
            raise;
    end;

    for agr_rec in (
        select
            *
        from
            json_table ( v_json_text, '$.HALO_message.AGREEMENTS[*]'
                columns (
                    agreementnumber varchar2 ( 255 ) path '$.AGREEMENTNUMBER',
                    agreementtype varchar2 ( 2000 ) format json path '$.AGREEMENTTYPE',--string array
                    agreementmanagerfirstname varchar2 ( 40 ) path '$.AGREEMENTMANAGERFIRSTNAME',
                    agreementmanagerlastname varchar2 ( 40 ) path '$.AGREEMENTMANAGERLASTNAME',
                    agreementmanagerdepartment varchar2 ( 40 ) path '$.AGREEMENTMANAGERDEPARTMENT',
                    agreementmanageremail varchar2 ( 100 ) path '$.AGREEMENTMANAGEREMAIL',
                    agreementtitle varchar2 ( 500 ) path '$.AGREEMENTTITLE',
                    agreementurllink varchar2 ( 3200 ) path '$.AGREEMENTURLLINK',
                    agreementeffectivedate varchar2 ( 50 ) path '$.AGREEMENTEFFECTIVEDATE',
                    agreementopenended varchar2 ( 50 ) path '$.AGREEMENTOPENENDED',
                    agreementexpirationdate varchar2 ( 50 ) path '$.AGREEMENTEXPIRATIONDATE',
                    agreementstatus varchar2 ( 50 ) path '$.AGREEMENTSTATUS',
                    agreementcomments varchar2 ( 3200 ) path '$.AGREEMENTCOMMENTS',
                    pvasubtype varchar2 ( 50 ) path '$.PVASUBTYPE',
                    psmfrelevant varchar2 ( 50 ) path '$.PSMFRELEVANT',
                    agreementterminationdate varchar2 ( 50 ) path '$.AGREEMENTTERMINATIONDATE',
                    agreementownerid varchar2 ( 50 ) path '$.AGREEMENTOWNER',
                    companyid varchar2 ( 100 ) format json path '$.ADDITIONALORGANISATIONID',
                    pvclause varchar2 ( 100 ) path '$.PVCLAUSE',
                    workflowstatus varchar2 ( 1000 ) path '$.WORKFLOWSTATUS'
                )
            )
    ) loop
        v_is_pv_agrmnt := 0;
        l_wf_id := 0;
        v_existing_master_id := 0;
        v_revision := 0;
        v_agr_revision := 0;
        v_agr_type_com_sep := '';
        v_counter := 0;
        v_is_new_agr_record := 0;
        v_current_task_id := 0;
        v_is_wf_complete := 0;
        v_metadata_count := 0;
        halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 2,
                                 'INCOMING AGREEMENTNUMBER: ' || agr_rec.agreementnumber);
        --Validation on mandatory columns
        if agr_rec.agreementtype is null
           or agr_rec.agreementnumber is null then
            -- Raise Business Rule violation
            l_status := 'Either AGREEMENT TYPE or AGREEMENT NUMBER is missing.';
            halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                     'Either AGREEMENTTYPE or AGREEMENTNUMBER is missing.');
            raise input_validation_ex;
        end if;
        --This section identifies the workflow for agreement. This logic may need to be updated for different clients.
        if
            agr_rec.agreementtype is not null
            and length(agr_rec.agreementtype) > 0
        then
            for agr_typ in (
                select
                    *
                from
                    json_table ( agr_rec.agreementtype, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            ) loop
                if ( upper(trim(agr_typ.value)) = upper(pv_clause_agrtype_name) ) then
                    v_is_pv_agrmnt := 1;
                end if;

                v_arg_type_id := halo.get_gom_lv_code_value(10,
                                                            1221,
                                                            upper(agr_typ.value));

                if ( v_counter = 0 ) then
                    v_agr_type_com_sep := v_arg_type_id;
                else
                    v_agr_type_com_sep := v_agr_type_com_sep
                                          || ','
                                          || v_arg_type_id;
                end if;

                v_counter := v_counter + 1;
            end loop;
        end if;

        if (
            v_is_pv_agrmnt = 1
            and upper(agr_rec.pvclause) = 'N'
        ) then
            l_wf_id := l_pv_agreement_wf_id;
        else
            if ( upper(agr_rec.pvclause) = 'Y' ) then
                l_wf_id := l_pv_clause_wf_id;
            else
                l_status := 'Agreement Number: '
                            || agr_rec.agreementnumber
                            || '; This agreement is nither a PV agreement nor a PV Clause';
                halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                         l_status);
                raise input_validation_ex;
            end if;
        end if;
       --Above section identifies the workflow for agreement. This logic may need to be updated for different clients.
        begin
            begin
                v_existing_master_id := get_arg_mstr_id_for_src_sys_ref(agr_rec.agreementnumber);
            exception
                when others then
                    l_status := 'Error while fetching existing master record for Agreement Number: '
                                || agr_rec.agreementnumber
                                || '. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                             l_status);
                    raise input_validation_ex;
            end;

            begin
                --V_ARG_OWNER_MASTER_ID := GET_MSTR_ID_FOR_SRC_SYS_REF(AGR_REC.AGREEMENTOWNERID);
                select
                    count(*)
                into l_id_exists
                from
                    gom_process_master
                where
                        source_system_ref = agr_rec.agreementownerid
                    and current_revision = 1
                    and rownum = 1
                    and master_wf_id = 83;

                if l_id_exists > 0 then
                    select
                        master_id
                    into v_arg_owner_master_id
                    from
                        gom_process_master
                    where
                            source_system_ref = agr_rec.agreementownerid
                        and current_revision = 1
                        and rownum = 1
                        and master_wf_id = 83;

                else
                    v_arg_owner_master_id := null;
                end if;

            exception
                when others then
                    l_status := 'Error while fetching Agreement Owner master record for Agreement owner id: '
                                || agr_rec.agreementownerid
                                || '. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                             l_status);
            end;

            begin --START gom_process_master new record
                if ( v_existing_master_id = 0 ) then
                    v_agr_revision := 1;
                    gom_create_new_record(
                        p_parent_id      => null,
                        p_wf_coreprocess => 2,
                        p_org_dest_id    => null, --l_destination_master_id,   
                        p_orgentity_id   => v_arg_owner_master_id,
                        p_territory_id   => null,
                        p_product_id     => null,
                        p_title          =>
                                 case
                                     when length(agr_rec.agreementtitle) > 255 then
                                         substr(agr_rec.agreementtitle, 1, 255)
                                     else
                                         agr_rec.agreementtitle
                                 end,
                        p_master_url     => agr_rec.agreementurllink,
                        p_wf_id          => l_wf_id,
                        p_description    =>
                                       case
                                           when length(agr_rec.agreementtitle) > 255 then
                                               agr_rec.agreementtitle
                                           else
                                               null
                                       end,
                        p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                        p_comments       => null,
                        p_new_record     => v_master_id,
                        p_schedule       => 1,
                        p_contents       => null,
                        p_wf_task_id     => null,
                        p_source_id      => agr_rec.agreementnumber,
                        p_source_notes   => agr_rec.agreementcomments
                    );

                    v_wf_task_instance_taskid := gom_wf_latest_task_inst_id(v_master_id);
                    v_is_new_agr_record := 1;
                    halo_db_logger.write_log('REST',
                                             'HALO',
                                             'AGREEMENT',
                                             'GOM_AGR_DATA_INSERT_CALL',
                                             2,
                                             'ARG inserted: created INTIAL Revision='
                                             || to_char(v_revision)
                                             || ' for Update of ARGEEMENT (having specified SENDER_LOCAL_CODE='
                                             || to_char(agr_rec.agreementnumber)
                                             || ')');

                elsif ( upper(agr_rec.pvclause) = 'N' ) then
                    v_master_id := v_existing_master_id;
                    v_current_task_id := gom_wf_current_task_id(v_master_id);
                    if ( v_current_task_id is null ) then -- IF manually completes the WF then current_task_id would be null, then create new WF
                        v_is_wf_complete := 1;
                    else
                        begin
                            select
                                lv_charval3
                            into v_is_wf_complete
                            from
                                gom_lv
                            where
                                    lv_refid = 620
                                and lv_numval2 = v_current_task_id;

                        exception
                            when others then
                                l_status := 'Uable to fetch completed status for task id:'
                                            || v_current_task_id
                                            || 'master ID: '
                                            || v_master_id
                                            || '. Error while creating master record. '
                                            || sqlerrm
                                            || chr(13)
                                            || chr(10)
                                            || dbms_utility.format_error_backtrace();

                                halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                                         l_status);
                                raise;
                        end;
                    end if;

                    if ( v_is_wf_complete = 1 ) then
                        v_wf_task_instance_taskid := gom_wf_latest_task_inst_id(v_master_id);
                        gom_wf_instance_allcomplete(v_wf_task_instance_taskid);
                        halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 2,
                                                 'Completed Workflow for V_WF_TASK_INSTANCE_TASKID:' || v_wf_task_instance_taskid);

                        v_wf_task_instance_taskid := null;
                        v_revision := master.create_new_revision(v_existing_master_id, null, null, agr_rec.agreementnumber);
                        v_wf_task_id := gom_get_first_wf_task_id(l_wf_id);
                        if v_wf_task_id is not null then
                            sdb_wf_new_task_instance(
                                workflow_id       => l_wf_id,
                                task_id           => v_wf_task_id,
                                processrecord_id  => v_master_id,
                                prec_revision     => v_revision,
                                notes             => null,
                                origin_id         => null,
                                v_instance_id_out => v_wf_task_instance_taskid
                            );
                        end if;

                        update gom_process_master
                        set
                            master_workflow_complete = 0
                        where
                                master_id = v_existing_master_id
                            and revision = v_revision;

                        v_is_new_agr_record := 1;
                        v_wf_task_instance_taskid := gom_wf_latest_task_inst_id(v_master_id);
                    else
                        v_revision := master.get_current_revision(v_master_id);
                        v_is_new_agr_record := 0;
                        v_wf_task_instance_taskid := gom_wf_latest_task_inst_id(v_master_id);
                    end if;

                    v_agr_revision := v_revision;
                    halo_db_logger.write_log('REST',
                                             'HALO',
                                             'AGREEMENT',
                                             'GOM_AGR_DATA_INSERT_CALL',
                                             2,
                                             'ARG insert: created new Revision='
                                             || to_char(v_revision)
                                             || ' for Update of AGREEMENT (having specified SENDER_LOCAL_CODE='
                                             || to_char(agr_rec.agreementnumber)
                                             || ')');

                else
                    v_master_id := v_existing_master_id;
                    v_revision := master.get_current_revision(v_master_id);
                    v_agr_revision := v_revision;
                    v_is_new_agr_record := 0;
                    v_wf_task_instance_taskid := gom_wf_latest_task_inst_id(v_master_id);
                end if;
            exception
                when others then
                    l_status := 'master ID: '
                                || v_master_id
                                || '. Error while creating master record. '
                                || sqlerrm
                                || chr(13)
                                || chr(10)
                                || dbms_utility.format_error_backtrace();

                    halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                             l_status);
                    raise input_validation_ex;
            end; --FINISH gom_process_master new record  
            if ( v_is_new_agr_record = 1 ) then
                begin-- Insert into GOM_AGREEMENTS                
                    insert into gom_agreements (
                        master_id,
                        revision,
                        agreement_contract_no,
                        agreement_descr,
                        agreement_owner,
                        agreement_contract_owner,
                        agreement_start_date,
                        agreement_stop_date_actual,
                        agreement_type_list,
                        company_id_list
                    ) values ( v_master_id,
                               v_agr_revision,
                               agr_rec.agreementnumber,
                               agr_rec.agreementcomments,
                               to_number(agr_rec.agreementownerid),
                               agr_rec.agreementmanagerfirstname
                               || ' '
                               || agr_rec.agreementmanagerlastname
                               || ' '
                               || agr_rec.agreementmanagerdepartment,
                               to_date(substr(agr_rec.agreementeffectivedate, 1, 10),
                                       'yyyy-mm-dd'),
                               to_date(substr(
                                   nvl(agr_rec.agreementterminationdate, agr_rec.agreementexpirationdate),
                                   1,
                                   10
                               ),
                                       'yyyy-mm-dd'),
                               v_agr_type_com_sep,
                               agr_rec.companyid ); 
                                -- TO UPDATE THE CURRENT REVISION COLUMN TO POINT TO LATEST REVISION
                    update gom_agreements tgt
                    set
                        tgt.current_revision = 0
                    where
                            tgt.master_id = v_master_id
                        and tgt.revision < v_agr_revision
                        and tgt.current_revision = 1;

                exception
                    when others then
                        l_status := 'master ID: '
                                    || v_master_id
                                    || '. AGREEMENT_CONTRACT_NO:'
                                    || agr_rec.agreementnumber
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                                 l_status);
                        raise input_validation_ex;
                end;

                begin -- HLP-1962 Insert into GOM_MASTER_METADATA for WORKFLOWSTATUS tag data
                    if ( agr_rec.workflowstatus is not null ) then
                        insert into gom_master_metadata (
                            master_id,
                            master_revision,
                            dataelement_name,
                            dataelement_value
                        ) values ( v_master_id,
                                   v_agr_revision,
                                   'WORKFLOWSTATUS',
                                   to_clob(agr_rec.workflowstatus) );

                    end if;

                exception
                    when others then
                        l_status := 'Inserting into GOM_MASTER_METADATA, master ID: '
                                    || v_master_id
                                    || '. MASTER_REVISION:'
                                    || v_agr_revision
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                                 l_status);
                        raise input_validation_ex;
                end;

            else
                begin
                    update gom_agreements
                    set
                        agreement_contract_no = agr_rec.agreementnumber,
                        agreement_descr = agr_rec.agreementcomments,
                        agreement_owner = to_number(agr_rec.agreementownerid),
                        agreement_contract_owner = agr_rec.agreementmanagerfirstname
                                                   || ' '
                                                   || agr_rec.agreementmanagerlastname
                                                   || ' '
                                                   || agr_rec.agreementmanagerdepartment,
                        agreement_start_date = to_date(substr(agr_rec.agreementeffectivedate, 1, 10),
        'yyyy-mm-dd'),
                        agreement_stop_date = to_date(substr(
                            nvl(agr_rec.agreementterminationdate, agr_rec.agreementexpirationdate),
                            1,
                            10
                        ),
        'yyyy-mm-dd'),
                        agreement_type_list = v_agr_type_com_sep,
                        company_id_list = agr_rec.companyid
                    where
                            master_id = v_master_id
                        and revision = v_agr_revision;

                    update gom_process_master
                    set
                        master_title =
                            case
                                when length(agr_rec.agreementtitle) > 255 then
                                    substr(agr_rec.agreementtitle, 1, 255)
                                else
                                    agr_rec.agreementtitle
                            end,
                        master_description =
                            case
                                when ( master_description is null
                                       and length(agr_rec.agreementtitle) > 255 ) then
                                    agr_rec.agreementtitle
                                else
                                    master_description
                            end,
                        master_url = agr_rec.agreementurllink,
                        master_orgentity_id = v_arg_owner_master_id
                    where
                            master_id = v_master_id
                        and current_revision = 1;

                    select
                        count(*)
                    into v_metadata_count
                    from
                        gom_master_metadata
                    where
                            master_id = v_master_id
                        and master_revision = v_agr_revision
                        and dataelement_name = 'WORKFLOWSTATUS';

                    if ( v_metadata_count > 0 ) then
                        update gom_master_metadata
                        set
                            dataelement_value = to_clob(agr_rec.workflowstatus)
                        where
                                master_id = v_master_id
                            and master_revision = v_agr_revision
                            and dataelement_name = 'WORKFLOWSTATUS';

                    else
                        insert into gom_master_metadata (
                            master_id,
                            master_revision,
                            dataelement_name,
                            dataelement_value
                        ) values ( v_master_id,
                                   v_agr_revision,
                                   'WORKFLOWSTATUS',
                                   to_clob(agr_rec.workflowstatus) );

                    end if;

                    halo_db_logger.write_log('REST',
                                             'HALO',
                                             'AGREEMENT',
                                             'GOM_AGR_DATA_INSERT_CALL',
                                             2,
                                             'ARG updated completed for Revision='
                                             || to_char(v_agr_revision)
                                             || ' for Update of AGREEMENT MASTER_ID: '
                                             || to_char(v_master_id)
                                             || '.');

                exception
                    when others then
                        l_status := 'update into GOM_Process_MASTER and gom_master_metadata , master ID: '
                                    || v_master_id
                                    || '. MASTER_REVISION:'
                                    || v_agr_revision
                                    || '. '
                                    || sqlerrm
                                    || chr(13)
                                    || chr(10)
                                    || dbms_utility.format_error_backtrace();

                        halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                                 l_status);
                        raise input_validation_ex;
                end;
            end if;

        end;

        begin
            if ( v_is_new_agr_record = 1 ) then -- HLP-2621
                gom_agr_org_linking(v_wf_task_instance_taskid);
            end if;
            if ( upper(agr_rec.pvclause) = 'N' ) then
                gom_agr_route_task(v_wf_task_instance_taskid);
            end if;

        exception
            when others then
                l_status := 'Linking of Agreement and Organization failed for master ID: '
                            || v_master_id
                            || '. MASTER_REVISION:'
                            || v_agr_revision
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('REST', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                         l_status);
        end;

    end loop;

    select
        json_object(
            'Master id' value v_master_id
        )
    into p_response
    from
        dual;
                          -- 'status' VALUE CASE WHEN LENGTH(L_STATUS)>0 THEN 'FAIL' ELSE 'PASS' END,
                          --  'error_message' VALUE l_status) INTO p_response FROM DUAL;
exception
    when input_validation_ex then
        select
            json_object(
                'Master id' value v_master_id,
                'status' value 'FAIL',
                'error_message' value l_status
            )
        into p_response
        from
            dual;

        raise_application_error(-20001, l_status);
    when others then
        l_status := substr(sqlerrm, 1, 1000);
        halo_db_logger.write_log('AGREEMENT', 'HALO', 'AGREEMENT', 'GOM_AGR_DATA_INSERT_CALL', 4,
                                 l_status);
        select
            json_object(
                'Master id' value v_master_id,
                'status' value 'FAIL',
                'error_message' value l_status
            )
        into p_response
        from
            dual;

end gom_agr_data_insert_call;
/

