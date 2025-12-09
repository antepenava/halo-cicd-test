-- liquibase formatted sql
-- changeset HALO:1764246481634 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert_mig.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert_mig.sql:null:78620b21dc31bb718d56c698a1bc6cf9266e2b63:create

create or replace procedure halo.gom_e2br3_icsr_data_insert_mig /******************************************************************************************************************
File Name     : GOM_E2BR3_ICSR_DATA_INSERT_MIG.SQL
Purpose       : To import JSON data to HALO DB using restful function as part of HALO 4.0 Release
Input         : JSON Format data
Change History
01-JAN-2022				1.0 Initial Version (Praveen Gupta)
01-JUN-2022				2.0 Various Changes (Praveen Gupta)
05-AUG-2022				2.1 Link Organization to ICSR (Praveen Gupta) HLP-1723
09-AUG-2022             2.2 Removed Hardcded Workflow IDs(Mitanshu) HLP-1725
10-AUG-2022				2.3 Added decoding function for c_2_r_5 tag HLP - 1844 
03-OCT-2022				2.4 Updated workflow to processing for pending cases from source. Also simplified the case expression and removed hardcoding.
******************************************************************************************************************/ (
    p_json_text            in clob,
    p_master_id            in number,
    p_revision             in number,
    p_batch_id             in number,
    p_case_revision_status out clob
) as

    l_record_prefix              varchar2(255) := gom_get_common_profile_value('Medicine Intake', 'Record prefix');
    v_s3folder                   varchar2(1000) := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER');
    l_source_case_status         varchar2(50);
   --l_intake_default_task_id         NUMBER := GOM_GET_COMMON_PROFILE_VALUE('Medicine Intake workflow routing', 'Default'); --not being used anymore
    l_duplicate_default_task_id  number := gom_get_common_profile_value('Medicine incident duplicate default workflow task ID', 'Default'
    );
    l_invalid_default_task_id    number := gom_get_common_profile_value('Medicine incident invalid default workflow task ID', 'Default'
    );
    l_processing_default_task_id number := gom_get_common_profile_value('Medicine incident processing default workflow task ID', 'Default'
    );
    l_intake_default_type_id     number := gom_get_common_profile_value('Medicine Intake type mapping', 'Default');
    l_processing_default_type_id number := gom_get_common_profile_value('Medicine Processing type mapping', 'Default');
    l_duplicate_default_type_id  number := gom_get_common_profile_value('Medicine Duplicate type mapping', 'Default');
    l_medicine_processing_wf_id  number := gom_get_common_profile_value('Medicine Intake workflow routing', 'GB-MHRA-PRC');
    l_medicine_duplicate_wf_id   number := gom_get_common_profile_value('Medicine Intake workflow routing', 'GB-MHRA-DUP');
    l_icsr_intake_wf_id          number := gom_get_common_profile_value('Medicine Intake workflow routing', 'GB-MHRA-INT');
    l_refuted_icsr_wf_id         number := gom_get_common_profile_value('Medicine Intake workflow routing', 'GB-MHRA-REF');
    v_wf_id                      number;
    v_wf_task_id                 number;
    l_type_id                    number;
    v_json_text                  clob;
    v_errorstring                varchar2(2000);
    v_new_master_id              number;
    v_revision                   number;
    v_batch_id                   number;
    l_default_first_sender       number := gom_get_common_profile_value('Medicine Intake', 'Default first sender (C.1.8.2)');
    l_receiver                   varchar2(100);
    l_receiver_err               varchar2(200);
    l_sender                     varchar2(100);
    l_sender_err                 varchar2(200);
    v_case_num                   varchar2(100);
    v_case_revision_status       clob;
    v_doc_json                   clob;
    l_id                         number;
    v_drug_id                    number;
    v_event_id                   number;
    v_instance_id_out            number;
begin
    gom_set_session_tz;
    v_json_text := p_json_text;
    v_new_master_id := p_master_id;
    v_revision := p_revision;
    v_batch_id := p_batch_id;
    v_case_revision_status := null;
    v_doc_json := null;
    halo_db_logger.write_log('REST', 'HALO', null, 'GOM_E2BR3_ICSR_DATA_INSERT_MIG', 1,
                             'Source ICSR Import process started: ');
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."C_1-IDENT"[*]'
                    columns (
                        case_num varchar2 path '$.CASE_NUM',
                        revision number path '$.REVISION',
                        generic_case_id number path '$.GENERIC_CASE_ID',
                        master_id number path '$.HALO_MASTER_ID',
                        child_num_1 number path '$.CHILD_NUM_1',
                        case_business_status_gc number path '$.CASE_BUSINESS_STATUS_GC',
                        c_1_1 varchar2 path '$.C_1_1',
                        c_1_2 timestamp path '$.C_1_2',
                        c_1_3 number path '$.C_1_3',
                        c_1_4 varchar2 path '$.C_1_4',
                        c_1_5 varchar2 path '$.C_1_5',
                        c_1_6_1 varchar2 path '$.C_1_6_1',
                        c_1_6_1_r_1 varchar2 path '$.C_1_6_1_R_1',
                        c_1_7 varchar2 path '$.C_1_7',
                        c_1_8_1 varchar2 path '$.C_1_8_1',
                        c_1_8_2 number path '$.C_1_8_2',
                        c_1_9_1 varchar2 path '$.C_1_9_1',
                        c_1_10 varchar2 path '$.C_1_10',
                        c_1_11_1 number path '$.C_1_11_1',
                        c_1_11_2 varchar2 path '$.C_1_11_2',
               --c_5_1 VARCHAR2 PATH '$.C_5_1',
                        c_5_2 varchar2 path '$.C_5_2',
                        c_5_3 varchar2 path '$.C_5_3',
                        c_5_4 number path '$.C_5_4',
                        c_3_1 number path '$.C_3_1',
                        c_3_2 varchar2 path '$.C_3_2',
                        c_3_3_1 varchar2 path '$.C_3_3_1',
                        c_3_3_2 varchar2 path '$.C_3_3_2',
                        c_3_3_3 varchar2 path '$.C_3_3_3',
                        c_3_3_4 varchar2 path '$.C_3_3_4',
                        c_3_3_5 varchar2 path '$.C_3_3_5',
                        c_3_4_1 varchar2 path '$.C_3_4_1',
                        c_3_4_2 varchar2 path '$.C_3_4_2',
                        c_3_4_3 varchar2 path '$.C_3_4_3',
                        c_3_4_4 varchar2 path '$.C_3_4_4',
                        c_3_4_5 varchar2 path '$.C_3_4_5',
                        c_3_4_8 varchar2 path '$.C_3_4_8',
                        c_3_4_6 varchar2 path '$.C_3_4_6',
                        c_3_4_7 varchar2 path '$.C_3_4_7',
                        serious_flag number path '$.SERIOUS_FLAG',
                        serious_bad_flag number path '$.SERIOUS_BAD_FLAG',
                        serious_mild_flag varchar2 path '$.SERIOUS_MILD_FLAG',
                        serious_discomfort_flag varchar2 path '$.SERIOUS_DISCOMFORT_FLAG',
                        seq_num varchar2 path '$.SEQ_NUM',
                        sender_identifier varchar2 path '$.SENDER_IDENTIFIER',
                        receiver_identifier varchar2 path '$.RECEIVER_IDENTIFIER',
                        message_number varchar2 path '$.MESSAGE_NUMBER',
                        master_notes clob path '$.MASTER_NOTES',
                        hcpreported number path '$.HCPREPORTED',
                        reportedtohcp number path '$.REPORTEDTOHCP',
                        ackpermissionhcp number path '$.ACKPERMISSIONHCP',
                        fupermissiongp number path '$.FUPERMISSIONGP',
                        fupermissionreporter number path '$.FUPERMISSIONREPORTER',
                        rmc_id number path '$.RMC_ID',
                        company_group_id number path '$.COMPANY_GROUP_ID',
                        company_number varchar2 path '$.COMPANY_NUMBER',
                        yellow_card_type varchar2 path '$.YELLOW_CARD_TYPE',
                        same_as_reporter varchar2 path '$.SAME_AS_REPORTER'
                    )
                )
        ) loop
            v_case_revision_status := null;
            v_revision := case_rec.revision;
            v_case_num := case_rec.case_num;
            v_new_master_id := nvl(case_rec.master_id, p_master_id);
            select
                case
                    when case_rec.case_business_status_gc = 16925 then
                        'DUPLICATE' --Duplicate Closed
                    when case_rec.case_business_status_gc in ( 16920, 16921, 16928 ) then
                        'INVALID' --Invalid 
                    when case_rec.case_business_status_gc = 16919 then
                        'PENDING' --Pending 
                    else
                        'CLOSED'
                end
            into l_source_case_status
            from
                dual;
		/* OBS: We find the organization with E2B identifier matching SENDER IDENTIFIER from Sentinel */
            begin
                select
                    max(orgentities_id) -- If multiple organizations share the same E2B identifier, then we use the latest record 
                into l_sender
                from
                    gom_orgentities
                where
                        e2b_identifier = case_rec.sender_identifier
                    and current_revision = 1;

            exception
                when no_data_found then
                    l_sender_err := 'Unable to find an Organization for the following identifier: ' || case_rec.sender_identifier;
                when others then
                    l_sender_err := 'Unable to find a unique Organization for the following identifier: ' || case_rec.sender_identifier
                    ;
            end; 
         /* OBS: We find the organization with E2B identifier matching RECEIVER IDENTIFIER from Sentinel */
            begin
                select
                    max(orgentities_id) -- If multiple organizations share the same E2B identifier, then we use the latest record 
                into l_receiver
                from
                    gom_orgentities
                where
                        e2b_identifier = case_rec.receiver_identifier
                    and current_revision = 1;

            exception
                when no_data_found then
                    l_receiver_err := 'Unable to find an Organization for the following identifier: ' || case_rec.receiver_identifier
                    ;
                when others then
                    l_receiver_err := 'Unable to find a unique Organization for the following identifier: ' || case_rec.receiver_identifier
                    ;
            end;

            select
                decode(l_source_case_status, 'DUPLICATE', l_medicine_duplicate_wf_id, 'PENDING', l_medicine_processing_wf_id,
                       'INVALID', l_refuted_icsr_wf_id, l_medicine_processing_wf_id)
            into v_wf_id
            from
                dual;

            begin 
		     -- Get target type FROM system switch 
                begin
                    select
                        lv_charval2
                    into l_type_id
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and upper(lv_charval1) = decode(l_source_case_status,
                                                        'DUPLICATE',
                                                        upper('Medicine Duplicate type mapping'),
                                                        'PENDING',
                                                        upper('Medicine Processing type mapping'),
                                                        'INVALID',
                                                        upper('Medicine Duplicate type mapping'),
                                                        upper('Medicine Processing type mapping'))
                        and ( instr(case_rec.c_1_1, lv_charval3) > 0
                              or instr(case_rec.c_1_8_1, lv_charval3) > 0 );

                exception
                    when others then
                        l_type_id :=
                            case
                                when l_source_case_status = 'DUPLICATE' then
                                    l_duplicate_default_type_id
                                when l_source_case_status = 'PENDING'   then
                                    l_processing_default_type_id
                                when l_source_case_status = 'INVALID'   then
                                    l_duplicate_default_type_id
                                else
                                    l_processing_default_type_id
                            end;
                end;

                begin
                    select
                        lv_numval1
                    into l_type_id
                    from
                        gom_lv
                    where
                            lv_refid = 10 -- master types
                        and lv_numval2 = v_wf_id
                        and lv_charval1 = (
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 10
                                and lv_numval1 = l_type_id
                        );

                exception
                    when others then
                        l_type_id := null;
                end;

                gom_create_new_record_mig(
                    p_parent_id                => null,
                    p_wf_coreprocess           => 1,
                    p_org_dest_id              => l_sender,
                    p_orgentity_id             => l_receiver,
                    p_territory_id             => null,
                    p_product_id               => null,
                    p_title                    => 'Migrated Case: '
                               || nvl(case_rec.c_1_1, case_rec.case_num),
                    p_master_url               => case_rec.case_num,
                    p_wf_id                    => v_wf_id,
                    p_description              => null,
                    p_type                     => l_type_id,
                    p_comments                 => null,
                    p_new_record               => v_new_master_id,
                    p_wf_task_id               =>
                                  case
                                      when l_source_case_status = 'DUPLICATE' then
                                          l_duplicate_default_task_id
                                      when l_source_case_status = 'PENDING'   then
                                          l_processing_default_task_id
                                      when l_source_case_status = 'INVALID'   then
                                          l_invalid_default_task_id
                                      else
                                          l_processing_default_task_id
                                  end,
                    p_revision                 => v_revision,
                    p_master_notes             => case_rec.master_notes,
                    p_master_workflow_complete =>
                                                case
                                                    when l_source_case_status <> 'PENDING' then
                                                        1
                                                    else
                                                        0
                                                end
                );

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_CREATE_NEW_RECORD_MIG: '
                                              || sqlerrm;
                    goto next_loop;
            end;

            begin
                gom_create_child_record_mig(
                    p_child_id        => v_new_master_id,
                    p_page_id         => 14,
                    p_child_char255_2 => case_rec.case_num,
                    p_child_num_1     =>
                                   case
                                       when case_rec.case_num = case_rec.child_num_1 then
                                           null
                                       else
                                           case_rec.child_num_1
                                   end,
                    p_child_num_2     => case_rec.case_num,
                    p_child_num_3     => case_rec.case_business_status_gc,
                    p_child_revision  => v_revision
                );
            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_CREATE_CHILD_RECORD_MIG: '
                                              || sqlerrm;
                    goto next_loop;
            end;

            begin
                insert into gom_e2br3_c (
                    id,
                    master_id,
            --CASE_NUM,
                    revision,
            --GENERIC_CASE_ID,
                    c_1_1,
                    c_1_2,
                    c_1_3,
                    c_1_4,
                    c_1_5,
                    c_1_6_1,
                    c_1_6_1_r_1,
                    c_1_7,
                    c_1_8_1,
                    c_1_8_2,
                    c_1_9_1,   
            --C_1_10,
                    c_1_11_1,
                    c_1_11_2,
            --C_5_1,
                    c_5_2,
                    c_5_3,
                    c_5_4,
                    c_3_1,
                    c_3_2,
                    c_3_3_1,
                    c_3_3_2,
                    c_3_3_3,
                    c_3_3_4,
                    c_3_3_5,
                    c_3_4_1,
                    c_3_4_2,
                    c_3_4_3,
                    c_3_4_4,
                    c_3_4_5,
                    c_3_4_8,
                    c_3_4_6,
                    c_3_4_7,
                    seq_num,
                    hcpreported,
                    reportedtohcp,
                    ackpermissionhcp,
                    fupermissiongp,
                    fupermissionreporter
                ) values ( gom_e2br3_c_seq.nextval,
                           v_new_master_id,
                           v_revision,
            --case_rec.CASE_NUM,
            --case_rec.GENERIC_CASE_ID,
                           case_rec.c_1_1,
                           case_rec.c_1_2,
                           case_rec.c_1_3,
                           case_rec.c_1_4,
                           case_rec.c_1_5,
                           case_rec.c_1_6_1,
                           case_rec.c_1_6_1_r_1,
                           case_rec.c_1_7,
                           case_rec.c_1_8_1,
                           case_rec.c_1_8_2,
                           case_rec.c_1_9_1,   
            --case_rec.c_1_10,
                           case_rec.c_1_11_1,
                           case_rec.c_1_11_2,
            --case_rec.c_5_1,
                           case_rec.c_5_2,
                           case_rec.c_5_3,
                           case_rec.c_5_4,
                           case_rec.c_3_1,
                           case_rec.c_3_2,
                           case_rec.c_3_3_1,
                           case_rec.c_3_3_2,
                           case_rec.c_3_3_3,
                           case_rec.c_3_3_4,
                           case_rec.c_3_3_5,
                           case_rec.c_3_4_1,
                           case_rec.c_3_4_2,
                           case_rec.c_3_4_3,
                           case_rec.c_3_4_4,
                           case_rec.c_3_4_5,
                           case_rec.c_3_4_8,
                           case_rec.c_3_4_6,
                           case_rec.c_3_4_7,
                           case_rec.seq_num,
                           case_rec.hcpreported,
                           case_rec.reportedtohcp,
                           case_rec.ackpermissionhcp,
                           case_rec.fupermissiongp,
                           case_rec.fupermissionreporter );

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_E2BR3_C: '
                                              || sqlerrm;
            end;

            begin
                if case_rec.rmc_id is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'RMC_ID',
                               case_rec.rmc_id );

                end if;

                if case_rec.company_group_id is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'COMPANY_GROUP_ID',
                               case_rec.company_group_id );

                end if;

                if case_rec.company_number is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'COMPANY_NUMBER',
                               case_rec.company_number );

                end if;

                if case_rec.yellow_card_type is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'YELLOW_CARD_TYPE',
                               case_rec.yellow_card_type );

                end if;

                if case_rec.same_as_reporter is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'SAME_AS_REPORTER',
                               case_rec.same_as_reporter );

                end if;

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_MASTER_METADATA: '
                                              || sqlerrm;
            end;

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in C_1-IDENT array: '
                                      || sqlerrm;
            goto next_loop;
    end;
   ----------------------------------------------C_1_9_R----------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$.C_1_9_1_R[*]'
                    columns (
                        c_1_9_1_r_1 varchar2 path '$.C_1_9_1_R_1',
                        c_1_9_1_r_2 varchar2 path '$.C_1_9_1_R_2'
                    )
                )
        ) loop
            insert into gom_e2br3_c_1_9_1_r (
                master_id,
                revision,
                c_1_9_1_r_1,
                c_1_9_1_r_2
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.c_1_9_1_r_1,
                       case_rec.c_1_9_1_r_2 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in C_1_9_1_R array: '
                                      || sqlerrm;
    end;
   ----------------------------------------------C_1_10_R----------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."C_1_10-LINKED_REPORTS"[*]'
                    columns (
                        c_1_10_r varchar2 path '$.C_1_10_R'
                    )
                )
        ) loop
            insert into gom_e2br3_c_1_10_r (
                master_id,
                revision,
                c_1_10_r
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.c_1_10_r );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in C_1_9_1_R array: '
                                      || sqlerrm;
    end;
   ------------------------------------------------------C_2_R_1--------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."C_2-PROPERTIES"[*]'
                    columns (
                        c_2_r_1_1 varchar2 path '$.C_2_R_1_1',
                        c_2_r_1_2 varchar2 path '$.C_2_R_1_2',
                        c_2_r_1_3 varchar2 path '$.C_2_R_1_3',
                        c_2_r_1_4 varchar2 path '$.C_2_R_1_4',
                        c_2_r_2_1 varchar2 path '$.C_2_R_2_1',
                        c_2_r_2_2 varchar2 path '$.C_2_R_2_2',
                        c_2_r_2_3 varchar2 path '$.C_2_R_2_3',
                        c_2_r_2_4 varchar2 path '$.C_2_R_2_4',
                        c_2_r_2_5 varchar2 path '$.C_2_R_2_5',
                        c_2_r_2_6 varchar2 path '$.C_2_R_2_6',
                        c_2_r_2_7 varchar2 path '$.C_2_R_2_7',
                        c_2_r_3 varchar2 path '$.C_2_R_3',
                        c_2_r_4 varchar2 path '$.C_2_R_4',
                        c_2_r_5 number path '$.C_2_R_5',
                        reporter_email_address varchar2 path '$.REPORTER_EMAIL_ADDRESS',
                        seq_num number path '$.SEQ_NUM',
                        speciality varchar2 path '$.SPECIALITY',
			   --QUALIFICATION_GC NUMBER PATH '$.QUALIFICATION_GC',
                        other_contact number path '$.OTHER_CONTACT'
                    )
                )
        ) loop
            insert into gom_e2br3_c_2_r (
                master_id,
                revision,
                c_2_r_1_1,
                c_2_r_1_2,
                c_2_r_1_3,
                c_2_r_1_4,
                c_2_r_2_1,
                c_2_r_2_2,
                c_2_r_2_3,
                c_2_r_2_4,
                c_2_r_2_5,
                c_2_r_2_6,
                c_2_r_2_7,
                c_2_r_3,
                c_2_r_4,
                c_2_r_5,
                reporteremailaddress,
                seq_num,
                speciality,
			   --OTHER_QUALIFICATION,
                othercontact
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.c_2_r_1_1,
                       case_rec.c_2_r_1_2,
                       case_rec.c_2_r_1_3,
                       case_rec.c_2_r_1_4,
                       case_rec.c_2_r_2_1,
                       case_rec.c_2_r_2_2,
                       case_rec.c_2_r_2_3,
                       case_rec.c_2_r_2_4,
                       case_rec.c_2_r_2_5,
                       case_rec.c_2_r_2_6,
                       case_rec.c_2_r_2_7,
                       case_rec.c_2_r_3,
                       case_rec.c_2_r_4,
                       decode(case_rec.c_2_r_5, 1, 1, 0, null),
                       case_rec.reporter_email_address,
                       case_rec.seq_num,
                       case_rec.speciality,
			   /*(SELECT LV_ID 
			    FROM GOM_LV 
				WHERE LV_REFID = 540 
				AND LV_NUMVAL1 = case_rec.QUALIFICATION_GC),*/
                       case_rec.other_contact );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_C_2_R array: '
                                      || sqlerrm;
    end;
   ----------------------------------------------C_4_R------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."C_4-LITERATURE_REFERENCES"[*]'
                    columns (
                        c_4_r_1 varchar2 path '$.C_4_R_1'
                    )
                )
        ) loop
            insert into gom_e2br3_c_4_r (
                master_id,
                revision,
                c_4_r_1
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.c_4_r_1 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_C_4_R array: '
                                      || sqlerrm;
    end;
     ----------------------------------------------D_1--------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D-PATIENT"[*]'
                    columns (
                        d_1 varchar2 path '$.D_1',
                        d_1_1_1 varchar2 path '$.D_1_1_1',
                        d_1_1_2 varchar2 path '$.D_1_1_2',
                        d_1_1_3 varchar2 path '$.D_1_1_3',
                        d_1_1_4 varchar2 path '$.D_1_1_4',
                        d_2_1 varchar2 path '$.D_2_1',
                        d_2_2a number path '$.D_2_2A',
                        d_2_2b varchar2 path '$.D_2_2B',
                        d_2_2_1a number path '$.D_2_2_1A',
                        d_2_2_1b varchar2 path '$.D_2_2_1B',
                        d_2_3 number path '$.D_2_3',
                        d_3 number path '$.D_3',
                        d_4 number path '$.D_4',
                        d_5 varchar2 path '$.D_5',
                        d_6 varchar2 path '$.D_6',
                        d_7_2 clob path '$.D_7_2',
                        d_7_3 varchar2 path '$.D_7_3',
                        d_8 varchar2 path '$.D_8',
                        d_9_1 varchar2 path '$.D_9_1',
                        d_9_2 varchar2 path '$.D_9_2',
                        d_9_3 varchar2 path '$.D_9_3',
                        d_9_4 varchar2 path '$.D_9_4',
                        d_10_1 varchar2 path '$.D_10_1',
                        d_10_2_1 varchar2 path '$.D_10_2_1',
                        d_10_2_2a number path '$.D_10_2_2A',
                        d_10_2_2b varchar2 path '$.D_10_2_2B',
                        d_10_3 varchar2 path '$.D_10_3',
                        d_10_4 number path '$.D_10_4',
                        d_10_5 number path '$.D_10_5',
                        d_10_6 varchar2 path '$.D_10_6',
                        d_10_7_2 clob path '$.D_10_7_2',
			   --D_10_7_1 CLOB PATH '$.D_10_7_1',
                        d_10_8 varchar2 path '$.D_10_8',
                        patient_company_code varchar2 path '$.PATIENT_COMPANY_CODE',
                        patient_given_name varchar2 path '$.PATIENT_GIVEN_NAME',
                        seq_num varchar2 path '$.SEQ_NUM',
                        patientethnicity varchar2 path '$.PATIENTETHNICITY',
                        parentagegroup number path '$.PARENTAGEGROUP',
                        death_cause_ia_mc number path '$.DEATH_CAUSE_IA_MC',
                        death_cause_ia_ver_mc varchar2 path '$.DEATH_CAUSE_IA_VER_MC',
                        death_cause_ib_mc number path '$.DEATH_CAUSE_IB_MC',
                        death_cause_ib_ver_mc varchar2 path '$.DEATH_CAUSE_IB_VER_MC',
                        death_cause_ic_mc number path '$.DEATH_CAUSE_IC_MC',
                        death_cause_ic_ver_mc varchar2 path '$.DEATH_CAUSE_IC_VER_MC',
                        death_cause_ii_mc number path '$.DEATH_CAUSE_II_MC',
                        death_cause_ii_ver_mc varchar2 path '$.DEATH_CAUSE_II_VER_MC',
                        cause_unknown varchar2 path '$.CAUSE_UNKNOWN',
                        post_mortem_on_file varchar2 path '$.POST_MORTEM_ON_FILE',
                        sudden_death varchar2 path '$.SUDDEN_DEATH'
                    )
                )
        ) loop
            begin
                insert into gom_e2br3_d (
                    master_id,
                    revision,
                    d_1,
                    d_1_1_1,
                    d_1_1_2,
                    d_1_1_3,
                    d_1_1_4,
                    d_2_1,
                    d_2_2a,
                    d_2_2b,
                    d_2_2_1a,
                    d_2_2_1b,
                    d_2_3,
                    d_3,
                    d_4,
                    d_5,
                    d_6,
                    d_7_2,
                    d_7_3,
			   --D_8,
                    d_9_1,
			   --D_9_2,
                    d_9_3,
			   --D_9_4,
                    d_10_1,
                    d_10_2_1,
                    d_10_2_2a,
                    d_10_2_2b,
                    d_10_3,
                    d_10_4,
                    d_10_5,
                    d_10_6,
                    d_10_7_2,
			   --D_10_7_1,
			   --D_10_8,
                    patient_company_code,
                    patient_given_name,
                    seq_num,
                    patientethnicity,
                    parentagegroup
                ) values ( v_new_master_id,
                           v_revision,
                           case_rec.d_1,
                           case_rec.d_1_1_1,
                           case_rec.d_1_1_2,
                           case_rec.d_1_1_3,
                           case_rec.d_1_1_4,
                           case_rec.d_2_1,
                           case_rec.d_2_2a,
                           (
                               select
                                   lv_charval1
                               from
                                   gom_lv
                               where
                                       lv_refid = 508
                                   and lower(lv_charval3) = lower(case_rec.d_2_2b)
                           ),
                           case_rec.d_2_2_1a,
                           case_rec.d_2_2_1b,
                           case_rec.d_2_3,
                           case_rec.d_3,
                           case_rec.d_4,
                           case_rec.d_5,
                           case_rec.d_6,
                           case_rec.d_7_2,
                           case_rec.d_7_3,
			   --case_rec.D_8,
                           case_rec.d_9_1,
			   --case_rec.D_9_2,
                           case_rec.d_9_3,
			   --case_rec.D_9_4,
                           case_rec.d_10_1,
                           case_rec.d_10_2_1,
                           case_rec.d_10_2_2a,
                           case_rec.d_10_2_2b,
                           case_rec.d_10_3,
                           case_rec.d_10_4,
                           case_rec.d_10_5,
                           case_rec.d_10_6,
                           case_rec.d_10_7_2,
			   --case_rec.D_10_7_1,
			   --case_rec.D_10_8,
                           case_rec.patient_company_code,
                           case_rec.patient_given_name,
                           case_rec.seq_num,
                           case_rec.patientethnicity,
                           case_rec.parentagegroup );

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in gom_e2br3_D array: '
                                              || sqlerrm;
            end;
         --------------------------------GOM_E2BR3_D_9_4_R------------------------
            begin
                if case_rec.death_cause_ia_mc is not null then
                    insert into gom_e2br3_d_9_4_r (
                        id,
                        master_id,
                        revision,
                        d_9_4_r_1a,
                        d_9_4_r_1b
                    ) values ( gom_e2br3_d_9_4_r_seq.nextval,
                               v_new_master_id,
                               v_revision,
                               case_rec.death_cause_ia_ver_mc,
                               case_rec.death_cause_ia_mc );

                end if;

                if case_rec.death_cause_ib_mc is not null then
                    insert into gom_e2br3_d_9_4_r (
                        id,
                        master_id,
                        revision,
                        d_9_4_r_1a,
                        d_9_4_r_1b
                    ) values ( gom_e2br3_d_9_4_r_seq.nextval,
                               v_new_master_id,
                               v_revision,
                               case_rec.death_cause_ib_ver_mc,
                               case_rec.death_cause_ib_mc );

                end if;

                if case_rec.death_cause_ic_mc is not null then
                    insert into gom_e2br3_d_9_4_r (
                        id,
                        master_id,
                        revision,
                        d_9_4_r_1a,
                        d_9_4_r_1b
                    ) values ( gom_e2br3_d_9_4_r_seq.nextval,
                               v_new_master_id,
                               v_revision,
                               case_rec.death_cause_ic_ver_mc,
                               case_rec.death_cause_ic_mc );

                end if;

                if case_rec.death_cause_ii_mc is not null then
                    insert into gom_e2br3_d_9_4_r (
                        id,
                        master_id,
                        revision,
                        d_9_4_r_1a,
                        d_9_4_r_1b
                    ) values ( gom_e2br3_d_9_4_r_seq.nextval,
                               v_new_master_id,
                               v_revision,
                               case_rec.death_cause_ii_ver_mc,
                               case_rec.death_cause_ii_mc );

                end if;

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_E2BR3_D_9_4_R array: '
                                              || sqlerrm;
            end;
		 -------------------------------------GOM_MASTER_METADATA-------------------------
            begin
                if case_rec.cause_unknown is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'CAUSE_UNKNOWN',
                               case_rec.cause_unknown );

                end if;

                if case_rec.post_mortem_on_file is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'POST_MORTEM_ON_FILE',
                               case_rec.post_mortem_on_file );

                end if;

                if case_rec.sudden_death is not null then
                    insert into gom_master_metadata (
                        master_id,
                        master_revision,
                        dataelement_name,
                        dataelement_value
                    ) values ( v_new_master_id,
                               v_revision,
                               'SUDDEN_DEATH',
                               case_rec.sudden_death );

                end if;

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in GOM_MASTER_METADATA array: '
                                              || sqlerrm;
            end;

        end loop;
    end;
    ----------------------------------------------D_7_1_R----------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_7_1-PATIENT_MEDICAL_HISTORIES"[*]'
                    columns (
                        d_7_1_r_1a varchar2 path '$.D_7_1_R_1A',
                        d_7_1_r_1b number path '$.D_7_1_R_1B',
                        d_7_1_r_2 varchar2 path '$.D_7_1_R_2',
                        d_7_1_r_3 varchar2 path '$.D_7_1_R_3',
                        d_7_1_r_4 varchar2 path '$.D_7_1_R_4',
                        d_7_1_r_5 varchar2 path '$.D_7_1_R_5',
                        d_7_1_r_6 varchar2 path '$.D_7_1_R_6'
                    )
                )
        ) loop
            insert into gom_e2br3_d_7_1_r (
               --ID,
                master_id,
                revision,
                d_7_1_r_1a,
                d_7_1_r_1b,
                d_7_1_r_2,
                d_7_1_r_3,
                d_7_1_r_4,
                d_7_1_r_5,
                d_7_1_r_6
            ) values (
               --"GOM_E2BR3_D_10_7_1_R_SEQ".nextval,
             v_new_master_id,
                       v_revision,
                       case_rec.d_7_1_r_1a,
                       case_rec.d_7_1_r_1b,
                       case_rec.d_7_1_r_2,
                       decode(case_rec.d_7_1_r_3, 'N', 'false', 'Y', 'true',
                              'U', 'UNK', 'None', 'UNK', case_rec.d_7_1_r_3),
                       case_rec.d_7_1_r_4,
                       case_rec.d_7_1_r_5,
                       case_rec.d_7_1_r_6 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_7_1_R array: '
                                      || sqlerrm;
    end;
      ----------------------------------------------D_10_7_1_R-------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_10_7_1_R-PARENT_MEDICAL_HISTORIES"[*]'
                    columns (
                        d_10_7_1_r_5 varchar2 path '$.D_10_7_1_R_5',
                        d_10_7_1_r_3 varchar2 path '$.D_10_7_1_R_3',
                        d_10_7_1_r_4 varchar2 path '$.D_10_7_1_R_4',
                        d_10_7_1_r_1b number path '$.D_10_7_1_R_1B',
                        d_10_7_1_r_1a varchar2 path '$.D_10_7_1_R_1A',
                        d_10_7_1_r_2 varchar2 path '$.D_10_7_1_R_2'
                    )
                )
        ) loop
            insert into gom_e2br3_d_10_7_1_r (
                master_id,
                revision,
                d_10_7_1_r_5,
                d_10_7_1_r_3,
                d_10_7_1_r_4,
                d_10_7_1_r_1a,
                d_10_7_1_r_1b,
                d_10_7_1_r_2
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.d_10_7_1_r_5,
                       case_rec.d_10_7_1_r_3,
                       case_rec.d_10_7_1_r_4,
                       case_rec.d_10_7_1_r_1a,
                       case_rec.d_10_7_1_r_1b,
                       case_rec.d_10_7_1_r_2 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_7_1_R array: '
                                      || sqlerrm;
    end;
      ----------------------------------------------D_10_8_R-------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_10_8_R-PARENT_PASTDRUG_THERAPY"[*]'
                    columns (
                        d_10_8_r_5 varchar2 path '$.D_10_8_R_5',
                        d_10_8_r_4 varchar2 path '$.D_10_8_R_4',
                        d_10_8_r_7b varchar2 path '$.D_10_8_R_7B',
                        d_10_8_r_7a varchar2 path '$.D_10_8_R_7A',
                        d_10_8_r_6b varchar2 path '$.D_10_8_R_6B',
                        d_10_8_r_6a varchar2 path '$.D_10_8_R_6A',
                        migration_drug_type varchar2 path '$.MIGRATION_DRUG_TYPE',
                        migration_drug_term varchar2 path '$.MIGRATION_DRUG_TERM',
                        migration_drug_code number path '$.MIGRATION_DRUG_CODE',
                        atc_code varchar2 path '$.ATC_CODE',
                        d_10_8_r_1 varchar2 path '$.D_10_8_R_1'
                    )
                )
        ) loop
            insert into gom_e2br3_d_10_8_r (
                master_id,
                revision,
                d_10_8_r_5,
                d_10_8_r_4,
                d_10_8_r_7b,
                d_10_8_r_7a,
                d_10_8_r_6b,
                d_10_8_r_6a,
                migration_drug_type,
                migration_drug_term,
                migration_drug_code,
                atc_code,
                d_10_8_r_1
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.d_10_8_r_5,
                       case_rec.d_10_8_r_4,
                       case_rec.d_10_8_r_7b,
                       case_rec.d_10_8_r_7a,
                       case_rec.d_10_8_r_6b,
                       case_rec.d_10_8_r_6a,
                       case_rec.migration_drug_type,
                       case_rec.migration_drug_term,
                       case_rec.migration_drug_code,
                       case_rec.atc_code,
                       case_rec.d_10_8_r_1 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_10_8_R array: '
                                      || sqlerrm;
    end;
      ----------------------------------------------D_8_R------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_8_R-PATIENT_PASTDRUG_THERAPY"[*]'
                    columns (
                        d_8_r_5 varchar2 path '$.D_8_R_5',
                        d_8_r_4 varchar2 path '$.D_8_R_4',
                        d_8_r_7b number path '$.D_8_R_7B',
                        d_8_r_7a varchar2 path '$.D_8_R_7A',
                        d_8_r_6b varchar2 path '$.D_8_R_6B',
                        d_8_r_6a varchar2 path '$.D_8_R_6A',
                        migration_drug_type varchar2 path '$.MIGRATION_DRUG_TYPE',
                        migration_drug_term varchar2 path '$.MIGRATION_DRUG_TERM',
                        migration_drug_code number path '$.MIGRATION_DRUG_CODE',
                        atc_code varchar2 path '$.ATC_CODE',
                        d_8_r_1 varchar2 path '$.D_8_R_1'
                    )
                )
        ) loop
            insert into gom_e2br3_d_8_r (
                master_id,
                revision,
                d_8_r_5,
                d_8_r_4,
                d_8_r_7b,
                d_8_r_7a,
                d_8_r_6b,
                d_8_r_6a,
                migration_drug_type,
                migration_drug_term,
                migration_drug_code,
                atc_code,
                d_8_r_1
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.d_8_r_5,
                       case_rec.d_8_r_4,
                       case_rec.d_8_r_7b,
                       case_rec.d_8_r_7a,
                       case_rec.d_8_r_6b,
                       case_rec.d_8_r_6a,
                       case_rec.migration_drug_type,
                       case_rec.migration_drug_term,
                       case_rec.migration_drug_code,
                       case_rec.atc_code,
                       case_rec.d_8_r_1 );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_8_R array: '
                                      || sqlerrm;
    end;
      ----------------------------------------------D_9_2_R----------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_9_2_R-PATIENT_DEATH_CAUSE"[*]'
                    columns (
                        d_9_2_r_1b number path '$.D_9_2_R_1B',
                        d_9_2_r_1a varchar2 path '$.D_9_2_R_1A'
                    )
                )
        ) loop
            insert into gom_e2br3_d_9_2_r (
                master_id,
                revision,
                d_9_2_r_1b,
                d_9_2_r_1a
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.d_9_2_r_1b,
                       case_rec.d_9_2_r_1a );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_9_2_R array: '
                                      || sqlerrm;
    end;
       ----------------------------------------------D_9_4_R----------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."D_9_4_R-PATIENT_DEATH_AUTOPSY"[*]'
                    columns (
                        d_9_4_r_1b number path '$.D_9_4_R_1B',
                        d_9_4_r_1a varchar2 path '$.D_9_4_R_1A'
                    )
                )
        ) loop
            insert into gom_e2br3_d_9_4_r (
                master_id,
                revision,
                d_9_4_r_1b,
                d_9_4_r_1a
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.d_9_4_r_1b,
                       case_rec.d_9_4_r_1a );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_D_9_2_R array: '
                                      || sqlerrm;
    end;
      ----------------------------------------------E----------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."E-REACTIONS"[*]'
                    columns (
                        e_i_1_1a varchar2 path '$.E_I_1_1A',
                        e_i_1_1b varchar2 path '$.E_I_1_1B',
                        e_i_1_2 varchar2 path '$.E_I_1_2',
                        e_i_2_1a varchar2 path '$.E_I_2_1A',
                        e_i_2_1b number path '$.E_I_2_1B',
                        e_i_3_1 number path '$.E_I_3_1',
                        e_i_3_2a varchar2 path '$.E_I_3_2A',
                        e_i_3_2b varchar2 path '$.E_I_3_2B',
                        e_i_3_2c varchar2 path '$.E_I_3_2C',
                        e_i_3_2d varchar2 path '$.E_I_3_2D',
                        e_i_3_2e varchar2 path '$.E_I_3_2E',
                        e_i_3_2f varchar2 path '$.E_I_3_2F',
                        e_i_4 varchar2 path '$.E_I_4',
                        e_i_5 varchar2 path '$.E_I_5',
                        e_i_6a number path '$.E_I_6A',
                        e_i_6b varchar2 path '$.E_I_6B',
                        e_i_7 number path '$.E_I_7',
                        e_i_8 varchar2 path '$.E_I_8',
                        e_i_9 varchar2 path '$.E_I_9',
                        treatment_possible_flag number path '$.TREATMENT_POSSIBLE_FLAG',
                        treatment_description_text varchar2 path '$.TREATMENT_DESCRIPTION_TEXT',
                        seriousnessmild varchar2 path '$.SERIOUSNESSMILD',
                        seriousnessuncomfortable varchar2 path '$.SERIOUSNESSUNCOMFORTABLE',
                        seriousnessaffectlifestyle varchar2 path '$.SERIOUSNESSAFFECTLIFESTYLE',
                        seq_num number path '$.SEQ_NUM',
                        e_i_intensity varchar2 path '$.E_I_INTENSITY',
                        alert_term number path '$.ALERT_TERM',
                        always_serious_term number path '$.ALWAYS_SERIOUS_TERM',
                        sequelae_freetext varchar2 path '$.SEQUELAE_FREETEXT',
                        g_k_9_i_3_1a number path '$.G_K_9_I_3_1A',
                        g_k_9_i_3_1b varchar2 path '$.G_K_9_I_3_1B',
                        g_k_9_i_3_2a number path '$.G_K_9_I_3_2A',
                        g_k_9_i_3_2b varchar2 path '$.G_K_9_I_3_2B'
                    )
                )
        ) loop
            insert into gom_e2br3_e (
                master_id,
                revision,
                e_i_1_1a,
                e_i_1_1b,
                e_i_1_2,
                e_i_2_1a,
                e_i_2_1b,
                e_i_3_1,
                e_i_3_2a,
                e_i_3_2b,
                e_i_3_2c,
                e_i_3_2d,
                e_i_3_2e,
                e_i_3_2f,
                e_i_4,
                e_i_5,
                e_i_6a,
                e_i_6b,
                e_i_7,
                e_i_8,
                e_i_9,
                treatment_possible_flag,
                treatment_description_text,
                seriousnessmild,
                seriousnessuncomfortable,
                seriousnessaffectlifestyle,
                seq_num,
                e_i_intensity,
                alert_term,
                always_serious_term,
                sequelae_freetext
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.e_i_1_1a,
                       case_rec.e_i_1_1b,
                       case_rec.e_i_1_2,
                       case_rec.e_i_2_1a,
                       case_rec.e_i_2_1b,
                       case_rec.e_i_3_1,
                       case_rec.e_i_3_2a,
                       case_rec.e_i_3_2b,
                       case_rec.e_i_3_2c,
                       case_rec.e_i_3_2d,
                       case_rec.e_i_3_2e,
                       case_rec.e_i_3_2f,
                       case_rec.e_i_4,
                       case_rec.e_i_5,
                       case_rec.e_i_6a,
                       case_rec.e_i_6b,
                       case_rec.e_i_7,
                       case_rec.e_i_8,
                       case_rec.e_i_9,
                       case_rec.treatment_possible_flag,
                       case_rec.treatment_description_text,
                       case_rec.seriousnessmild,
                       case_rec.seriousnessuncomfortable,
                       case_rec.seriousnessaffectlifestyle,
                       case_rec.seq_num,
                       case_rec.e_i_intensity,
                       case_rec.alert_term,
                       case_rec.always_serious_term,
                       case_rec.sequelae_freetext ) returning id into v_event_id;

            insert into gom_e2br3_e_mig_gtt (
                master_id,
                revision,
                event_id,
                e_i_2_1b,
                g_k_9_i_3_1a,
                g_k_9_i_3_1b,
                g_k_9_i_3_2a,
                g_k_9_i_3_2b
            ) values ( v_new_master_id,
                       v_revision,
                       v_event_id,
                       case_rec.e_i_2_1b,
                       case_rec.g_k_9_i_3_1a,
                       case_rec.g_k_9_i_3_1b,
                       case_rec.g_k_9_i_3_2a,
                       case_rec.g_k_9_i_3_2b );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_E array: '
                                      || sqlerrm;
    end;
   ----------------------------------------------F_R--------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."F-TESTS"[*]'
                    columns (
                        f_r_1 varchar2 path '$.F_R_1',
                        f_r_2_1 varchar2 path '$.F_R_2_1',
                        f_r_2_2a varchar2 path '$.F_R_2_2A',
                        f_r_2_2b number path '$.F_R_2_2B',
                        f_r_3_1 number path '$.F_R_3_1',
                        f_r_3_2 varchar2 path '$.F_R_3_2',
                        f_r_3_3 varchar2 path '$.F_R_3_3',
                        f_r_3_4 clob path '$.F_R_3_4',
                        f_r_4 varchar2 path '$.F_R_4',
                        f_r_4_unit varchar2 path '$.F_R_4_UNIT',
                        f_r_5 varchar2 path '$.F_R_5',
                        f_r_5_unit varchar2 path '$.F_R_5_UNIT',
                        f_r_6 clob path '$.F_R_6',
                        f_r_7 varchar2 path '$.F_R_7',
                        seq_num number path '$.SEQ_NUM'
                    )
                )
        ) loop
            insert into gom_e2br3_f_r (
                master_id,
                revision,
                f_r_1,
                f_r_2_1,
                f_r_2_2a,
                f_r_2_2b,
                f_r_3_1,
                f_r_3_2,
                f_r_3_3,
                f_r_3_4,
                f_r_4,
                f_r_4_unit,
                f_r_5,
                f_r_5_unit,
                f_r_6,
                f_r_7,
                seq_num
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.f_r_1,
                       case_rec.f_r_2_1,
                       case_rec.f_r_2_2a,
                       case_rec.f_r_2_2b,
                       case_rec.f_r_3_1,
                       case_rec.f_r_3_2,
                       case_rec.f_r_3_3,
                       case_rec.f_r_3_4,
                       case_rec.f_r_4,
                       case_rec.f_r_4_unit,
                       case_rec.f_r_5,
                       case_rec.f_r_5_unit,
                       case_rec.f_r_6,
                       case_rec.f_r_7,
                       case_rec.seq_num );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_F_R array: '
                                      || sqlerrm;
    end;
    ----------------------------------------------G_K--------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."G-DRUGS"[*]'
                    columns (
                        drug_id number path '$.DRUG_ID',
                        g_k_1 number path '$.G_K_1',
                        g_k_10_r1 number path '$.G_K_10_R1',
                        g_k_10_r2 number path '$.G_K_10_R2',
                        g_k_10_r3 number path '$.G_K_10_R3',
                        g_k_10_r4 number path '$.G_K_10_R4',
                        g_k_10_r5 number path '$.G_K_10_R5',
                        g_k_10_r6 number path '$.G_K_10_R6',
                        g_k_2_1_1a varchar2 path '$.G_K_2_1_1A',
                        g_k_2_1_1b number path '$.G_K_2_1_1B',
                        g_k_2_1_2a number path '$.G_K_2_1_2A',
                        g_k_2_1_2b varchar2 path '$.G_K_2_1_2B',
                        g_k_2_2 varchar2 path '$.G_K_2_2',
                        g_k_2_4 varchar2 path '$.G_K_2_4',
                        g_k_2_5 varchar2 path '$.G_K_2_5',
                        g_k_3_1 varchar2 path '$.G_K_3_1',
                        g_k_3_2 varchar2 path '$.G_K_3_2',
                        g_k_3_3 varchar2 path '$.G_K_3_3',
                        g_k_5a number path '$.G_K_5A',
                        g_k_5b varchar2 path '$.G_K_5B',
                        g_k_6a number path '$.G_K_6A',
                        g_k_6b varchar2 path '$.G_K_6B',
                        g_k_8 number path '$.G_K_8',
                        g_k_10 number path '$.G_K_10',
                        g_k_11 clob path '$.G_K_11',
                        target_pi_code number path '$.TARGET_PI_CODE',
                        acute_flag number path '$.ACUTE_FLAG',
                        bioavailability_flag number path '$.BIOAVAILABILITY_FLAG',
                        black_triangle_flag number path '$.BLACK_TRIANGLE_FLAG',
                        bt_assessor_flag number path '$.BT_ASSESSOR_FLAG',
                        controlled_release_flag number path '$.CONTROLLED_RELEASE_FLAG',
                        g_k_2_3_substances clob format json path '$."G_K_2_3-SUBSTANCES"',
                        g_k_10_r_additional_info clob format json path '$."G_K_10_R-ADDITIONAL_INFO"',
                        g_k_4 clob format json path '$.G_K_4',
                        g_k_7 clob format json path '$.G_K_7',
                        g_k_9_i clob format json path '$.G_K_9_I',
                        migration_drug_type varchar2 path '$.MIGRATION_DRUG_TYPE',
                        migration_drug_term varchar2 path '$.MIGRATION_DRUG_TERM',
                        migration_drug_code number path '$.MIGRATION_DRUG_CODE',
                        drugsource number path '$.DRUGSOURCE',
                        drugsourcetext varchar2 path '$.DRUGSOURCETEXT',
                        formulation_freetext varchar2 path '$.FORMULATION_FREETEXT'
                    )
                )
        ) loop
            insert into gom_e2br3_g_k (
                master_id,
                revision,
               --ZZ_PRODUCT_ID,
                g_k_1,
                g_k_2_1_1a,
                g_k_2_1_1b,
                g_k_2_1_2a,
                g_k_2_1_2b,
                g_k_2_2,
                g_k_2_4,
                g_k_2_5,
                g_k_3_1,
                g_k_3_2,
                g_k_3_3,
                g_k_5a,
                g_k_5b,
                g_k_6a,
                g_k_6b,
                g_k_8,
			   --G_K_10,
                g_k_11,
			   --TARGET_PI_CODE,
                acute_flag,
                bioavailability_flag,
                black_triangle_flag,
                bt_assessor_flag,
                controlled_release_flag,
                migration_drug_type,
                migration_drug_term,
                migration_drug_code,
                drugsource,
                drugsourcetext,
                formulation_freetext
            ) values ( v_new_master_id,
                       v_revision,
               --case_rec.DRUG_ID,
                       case_rec.g_k_1,
                       case_rec.g_k_2_1_1a,
                       case_rec.g_k_2_1_1b,
                       case_rec.g_k_2_1_2a,
                       case_rec.g_k_2_1_2b,
                       case_rec.g_k_2_2,
                       case_rec.g_k_2_4,
                       case_rec.g_k_2_5,
                       case_rec.g_k_3_1,
                       case_rec.g_k_3_2,
                       case_rec.g_k_3_3,
                       case_rec.g_k_5a,
                       case_rec.g_k_5b,
                       case_rec.g_k_6a,
                       case_rec.g_k_6b,
                       case_rec.g_k_8,
			   --case_rec.G_K_10,
                       case_rec.g_k_11,
			   --case_rec.TARGET_PI_CODE,
                       case_rec.acute_flag,
                       case_rec.bioavailability_flag,
                       case_rec.black_triangle_flag,
                       case_rec.bt_assessor_flag,
                       case_rec.controlled_release_flag,
                       case_rec.migration_drug_type,
                       case_rec.migration_drug_term,
                       case_rec.migration_drug_code,
                       case_rec.drugsource,
                       case_rec.drugsourcetext,
                       case_rec.formulation_freetext ) returning id into v_drug_id;
		  -----------------------------------------G_K_2_3_R---------------------------
            begin
                for case_rec_g_k_2_3_r in (
                    select
                        *
                    from
                        json_table ( to_clob(case_rec.g_k_2_3_substances), '$[*]'
                            columns (
                                drug_id number path '$.DRUG_ID',
                                g_k_2_3_r_1 varchar path '$.G_K_2_3_R_1',
                                g_k_2_3_r_2a number path '$.G_K_2_3_R_2A',
                                g_k_2_3_r_2b varchar2 path '$.G_K_2_3_R_2B',
                                g_k_2_3_r_3a number path '$.G_K_2_3_R_3A',
                                g_k_2_3_r_3b varchar2 path '$.G_K_2_3_R_3B',
                                g_k_2_3_r_1_kr_1a varchar2 path '$.G_K_2_3_R_1_KR_1A',
                                g_k_2_3_r_1_kr_1b varchar2 path '$.G_K_2_3_R_1_KR_1B',
                                target_substance_code varchar2 path '$.TARGET_SUBSTANCE_CODE',
                                seq_num varchar2 path '$.SEQ_NUM'
                            )
                        )
                ) loop
                    insert into gom_e2br3_g_k_2_3_r (
                        master_id,
                        revision,
				   --DRUG_ID,
                        product_id,
                        g_k_2_3_r_1,
                        g_k_2_3_r_2a,
                        g_k_2_3_r_2b,
                        g_k_2_3_r_3a,
                        g_k_2_3_r_3b,
                        g_k_2_3_r_1_kr_1a,
                        g_k_2_3_r_1_kr_1b,
				   --TARGET_SUBSTANCE_CODE,
                        seq_num
                    ) values ( v_new_master_id,
                               v_revision,
				   --case_rec.DRUG_ID,
                               v_drug_id,
                               case_rec_g_k_2_3_r.g_k_2_3_r_1,
                               case_rec_g_k_2_3_r.g_k_2_3_r_2a,
                               case_rec_g_k_2_3_r.g_k_2_3_r_2b,
                               case_rec_g_k_2_3_r.g_k_2_3_r_3a,
                               case_rec_g_k_2_3_r.g_k_2_3_r_3b,
                               case_rec_g_k_2_3_r.g_k_2_3_r_1_kr_1a,
                               case_rec_g_k_2_3_r.g_k_2_3_r_1_kr_1b,
				   --case_rec.TARGET_SUBSTANCE_CODE,
                               case_rec_g_k_2_3_r.seq_num );

                end loop;

            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in gom_e2br3_G_K_2_3_R array: '
                                              || sqlerrm;
            end;
		  -----------------------------------------G_K_4_R--------------------------------
            begin
                for case_rec_g_k_4_r in (
                    select
                        *
                    from
                        json_table ( to_clob(case_rec.g_k_4), '$[*]'
                            columns (
                                drug_id number path '$.DRUG_ID',
                                g_k_4_r_1a number path '$.G_K_4_R_1A',
                                g_k_4_r_1b varchar2 path '$.G_K_4_R_1B',
                                g_k_4_r_2 number path '$.G_K_4_R_2',
                                g_k_4_r_3 varchar2 path '$.G_K_4_R_3',
                                g_k_4_r_4 varchar2 path '$.G_K_4_R_4',
                                g_k_4_r_5 varchar2 path '$.G_K_4_R_5',
                                g_k_4_r_6a number path '$.G_K_4_R_6A',
                                g_k_4_r_6b varchar2 path '$.G_K_4_R_6B',
                                g_k_4_r_7 varchar2 path '$.G_K_4_R_7',
                                g_k_4_r_8 varchar2 path '$.G_K_4_R_8',
                                g_k_4_r_9_1 varchar2 path '$.G_K_4_R_9_1',
                                g_k_4_r_9_2a varchar2 path '$.G_K_4_R_9_2A',
                                g_k_4_r_9_2b varchar2 path '$.G_K_4_R_9_2B',
                                g_k_4_r_10_1 varchar2 path '$.G_K_4_R_10_1',
                                g_k_4_r_10_1_codelist number path '$.G_K_4_R_10_1_CODELIST',
                                g_k_4_r_10_2a varchar2 path '$.G_K_4_R_10_2A',
                                g_k_4_r_10_2b varchar2 path '$.G_K_4_R_10_2B',
                                g_k_4_r_11_1 varchar2 path '$.G_K_4_R_11_1',
                                g_k_4_r_11_1_codelist number path '$.G_K_4_R_11_1_CODELIST',
                                g_k_4_r_11_2a varchar2 path '$.G_K_4_R_11_2A',
                                g_k_4_r_11_2b varchar2 path '$.G_K_4_R_11_2B',
                                seq_num number path '$.SEQ_NUM'
                            )
                        )
                ) loop
                    insert into gom_e2br3_g_k_4_r (
                        id,
                        master_id,
                        revision,
				   --DRUG_ID,
                        product_id,
                        g_k_4_r_1a,
                        g_k_4_r_1b,
                        g_k_4_r_2,
                        g_k_4_r_3,
                        g_k_4_r_4,
                        g_k_4_r_5,
                        g_k_4_r_6a,
                        g_k_4_r_6b,
                        g_k_4_r_7,
                        g_k_4_r_8,
                        g_k_4_r_9_1,
                        g_k_4_r_9_2a,
                        g_k_4_r_9_2b,
                        g_k_4_r_10_1,
                        g_k_4_r_10_1_codelist,
                        g_k_4_r_10_2a,
                        g_k_4_r_10_2b,
                        g_k_4_r_11_1,
                        g_k_4_r_11_1_codelist,
                        g_k_4_r_11_2a,
                        g_k_4_r_11_2b,
                        seq_num
                    ) values ( gom_e2br3_g_k_4_r_seq.nextval,
                               v_new_master_id,
                               v_revision,
				   --DRUG_ID,
                               v_drug_id,
                               case_rec_g_k_4_r.g_k_4_r_1a,
                               case_rec_g_k_4_r.g_k_4_r_1b,
                               case_rec_g_k_4_r.g_k_4_r_2,
                               case_rec_g_k_4_r.g_k_4_r_3,
                               case_rec_g_k_4_r.g_k_4_r_4,
                               case_rec_g_k_4_r.g_k_4_r_5,
                               case_rec_g_k_4_r.g_k_4_r_6a,
                               case_rec_g_k_4_r.g_k_4_r_6b,
                               case_rec_g_k_4_r.g_k_4_r_7,
                               case_rec_g_k_4_r.g_k_4_r_8,
                               case_rec_g_k_4_r.g_k_4_r_9_1,
                               case_rec_g_k_4_r.g_k_4_r_9_2a,
                               case_rec_g_k_4_r.g_k_4_r_9_2b,
                               case_rec_g_k_4_r.g_k_4_r_10_1,
                               case_rec_g_k_4_r.g_k_4_r_10_1_codelist,
                               case_rec_g_k_4_r.g_k_4_r_10_2a,
                               case_rec_g_k_4_r.g_k_4_r_10_2b,
                               case_rec_g_k_4_r.g_k_4_r_11_1,
                               case_rec_g_k_4_r.g_k_4_r_11_1_codelist,
                               case_rec_g_k_4_r.g_k_4_r_11_2a,
                               case_rec_g_k_4_r.g_k_4_r_11_2b,
                               case_rec_g_k_4_r.seq_num );

                end loop;
            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in gom_e2br3_G_K_4_R array: '
                                              || sqlerrm;
            end; 
		  -------------------------------------G_K_7_R-------------------------------------------
            begin
                for case_rec_g_k_7_r in (
                    select
                        *
                    from
                        json_table ( to_clob(case_rec.g_k_7), '$[*]'
                            columns (
                                drug_id number path '$.DRUG_ID',
                                g_k_7_r_1 varchar2 path '$.G_K_7_R_1',
                                g_k_7_r_2a varchar2 path '$.G_K_7_R_2A',
                                g_k_7_r_2b number path '$.G_K_7_R_2B',
                                seq_num number path '$.SEQ_NUM'
                            )
                        )
                ) loop
                    insert into gom_e2br3_g_k_7_r (
                        master_id,
                        revision,
				   --DRUG_ID,
                        product_id,
                        g_k_7_r_1,
                        g_k_7_r_2a,
                        g_k_7_r_2b,
                        seq_num
                    ) values ( v_new_master_id,
                               v_revision,
				   --DRUG_ID,
                               v_drug_id,
                               case_rec_g_k_7_r.g_k_7_r_1,
                               case_rec_g_k_7_r.g_k_7_r_2a,
                               case_rec_g_k_7_r.g_k_7_r_2b,
                               case_rec_g_k_7_r.seq_num );

                end loop;
            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in gom_e2br3_G_K_7_R array: '
                                              || sqlerrm;
            end;
		 -----------------------------------G_K_9_I------------------------------------------------------
            begin
                for case_rec_g_k_9_i in (
                    select
                        *
                    from
                        json_table ( to_clob(case_rec.g_k_9_i), '$[*]'
                            columns (
                                g_k_9_i_1 number path '$.G_K_9_I_1',
                                g_k_9_i_4 varchar2 path '$.G_K_9_I_4',
                                drugreactionasses_mc number path '$.DRUGREACTIONASSES_MC',
                                drug_id number path '$.DRUG_ID',
                                reaction_id number path '$.REACTION_ID',
                                g_k_9_i_2_r_1 varchar2 path '$.G_K_9_I_2_R_1',
                                g_k_9_i_2_r_2 varchar2 path '$.G_K_9_I_2_R_2',
                                g_k_9_i_2_r_3 varchar2 path '$.G_K_9_I_2_R_3',
                                seq_num number path '$.SEQ_NUM'
                            )
                        )
                ) loop
                    insert into gom_e2br3_g_k_9_i (
                        master_id,
                        revision,
				   --G_K_9_I,
                        product_id,
                        event_id,
                        g_k_9_i_1,
                        g_k_9_i_3_1a,
                        g_k_9_i_3_1b,
                        g_k_9_i_3_2a,
                        g_k_9_i_3_2b,
                        g_k_9_i_4,
				   --DRUG_ID,
				   --REACTION_ID,
                        g_k_9_i_2_r_1,
                        g_k_9_i_2_r_2,
                        g_k_9_i_2_r_3,
                        seq_num
                    ) values ( v_new_master_id,
                               v_revision,
				   --case_rec.G_K_9_I,
                               v_drug_id,
                               (
                                   select
                                       event_id
                                   from
                                       gom_e2br3_e_mig_gtt
                                   where
                                           master_id = v_new_master_id
                                       and revision = v_revision
                                       and e_i_2_1b = case_rec_g_k_9_i.drugreactionasses_mc
                                       and rownum = 1
                               ),
                               case_rec_g_k_9_i.g_k_9_i_1,
                               (
                                   select
                                       g_k_9_i_3_1a
                                   from
                                       gom_e2br3_e_mig_gtt
                                   where
                                           master_id = v_new_master_id
                                       and revision = v_revision
                                       and e_i_2_1b = case_rec_g_k_9_i.drugreactionasses_mc
                                       and rownum = 1
                               ),
                               (
                                   select
                                       g_k_9_i_3_1b
                                   from
                                       gom_e2br3_e_mig_gtt
                                   where
                                           master_id = v_new_master_id
                                       and revision = v_revision
                                       and e_i_2_1b = case_rec_g_k_9_i.drugreactionasses_mc
                                       and rownum = 1
                               ),
                               (
                                   select
                                       g_k_9_i_3_2a
                                   from
                                       gom_e2br3_e_mig_gtt
                                   where
                                           master_id = v_new_master_id
                                       and revision = v_revision
                                       and e_i_2_1b = case_rec_g_k_9_i.drugreactionasses_mc
                                       and rownum = 1
                               ),
                               (
                                   select
                                       g_k_9_i_3_2b
                                   from
                                       gom_e2br3_e_mig_gtt
                                   where
                                           master_id = v_new_master_id
                                       and revision = v_revision
                                       and e_i_2_1b = case_rec_g_k_9_i.drugreactionasses_mc
                                       and rownum = 1
                               ),
                               case_rec_g_k_9_i.g_k_9_i_4,
				   --case_rec.DRUG_ID,
				   --case_rec.REACTION_ID,
                               case_rec_g_k_9_i.g_k_9_i_2_r_1,
                               case_rec_g_k_9_i.g_k_9_i_2_r_2,
                               case_rec_g_k_9_i.g_k_9_i_2_r_3,
                               case_rec_g_k_9_i.seq_num );

                end loop;
            exception
                when others then
                    v_case_revision_status := v_case_revision_status
                                              || 'Error in gom_e2br3_G_K_9_I array: '
                                              || sqlerrm;
            end;

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_G_K array: '
                                      || sqlerrm;
    end;
   ----------------------------------------------H----------------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."H-SUMMARY"[*]'
                    columns (
                        h_1 clob path '$.H_1',
                        h_2 clob path '$.H_2',
                        h_4 clob path '$.H_4',
                        h_3_r_1a varchar2 path '$.H_3_R_1A',
                        h_3_r_1b number path '$.H_3_R_1B'
                    )
                )
        ) loop
            insert into gom_e2br3_h (
                master_id,
                revision,
                h_1,
                h_2,
                h_4
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.h_1,
                       case_rec.h_2,
                       case_rec.h_4 );

            insert into gom_e2br3_h_3_r (
                master_id,
                revision,
                h_3_r_1a,
                h_3_r_1b
            ) values ( v_new_master_id,
                       v_revision,
                       case_rec.h_3_r_1a,
                       case_rec.h_3_r_1b );

        end loop;
    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in gom_e2br3_H, gom_e2br3_H_3_R array: '
                                      || sqlerrm;
    end;
   ----------------------------------------------Attachments------------------------------------------------------------
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$."C_1_6_1-DOCUMENTS"[*]'
                    columns (
                        document_id varchar2 path '$.DOCUMENT_ID',
                        dos_extension varchar2 path '$.DOS_EXTENSION',
                        azure_file_name varchar2 path '$.AZURE_FILE_NAME',
                        azure_file_path varchar2 path '$.AZURE_FILE_PATH',
                        filename_in_application varchar2 path '$.FILENAME_IN_APPLICATION'
                    )
                )
        ) loop
            l_id := null;
            gom_add_attachment(
                p_master_id            => v_new_master_id,
                p_revision             => v_revision,
                p_object_store_ref_key => v_s3folder
                                          || '/'
                                          || get_unique_key(v_new_master_id)
                                          || '/'
                                          || case_rec.azure_file_name,
                p_filename             => case_rec.azure_file_name,
                p_title                => case_rec.filename_in_application,
                p_description          => case_rec.dos_extension,
                p_author               => case_rec.document_id,
                p_comments             => case_rec.azure_file_path,
                p_related_narrative    => '',
                p_blob                 => null,
                p_id                   => l_id
            );

        end loop;

        begin
            select
                    json_object(
                        'documents' value json_arrayagg(
                            json_object(
                                'halo_doc_id' value id,
                                'documentum_doc_id' value author,
                                'docname' value filename,
                                'azurefilepath' value comments,
                                'appfilename' value title
                   --'aws_url' VALUE aws_url
                            returning clob)
                        returning clob)
                    returning clob)
                as documents
            into v_doc_json
            from
                (
                    select
                        id,
                        master_id,
                        revision,
                        filename,
                        author,
                        comments,
                        title
			 --, OBJECT_STORE_REF_KEY aws_url 
			 --GOM_S3_PRESIGNED_URL (p_object => OBJECT_STORE_REF_KEY, p_strip_quotes => 1, p_type => 'POST') aws_url
                    from
                        gom_attachment
                    where
                            master_id = v_new_master_id
                        and revision = v_revision
                )
            group by
                master_id,
                revision;

        exception
            when no_data_found then
                v_doc_json := null;
        end;

    exception
        when others then
            v_case_revision_status := v_case_revision_status
                                      || 'Error in C_1_6_1-DOCUMENTS array: '
                                      || sqlerrm;
    end;

    << next_loop >> gom_adr_import_log_proc(
        p_batch_id      => v_batch_id,
        p_adr_number    => v_case_num,
        p_adr_version   => v_revision,
        p_master_id     => v_new_master_id,
        p_revision      => v_revision,
        p_import_status =>
                         case
                             when v_case_revision_status is null then
                                 'PASS'
                             else
                                 'FAIL'
                         end,
        p_error_message => v_case_revision_status,
        p_version_json  => null,
        p_doc_json      => v_doc_json
    );
--Return Parameters
--p_case_revision_status := v_case_revision_status;
    commit;
    gom_e2br3_proc_icsr_json_import_log('INFO', 'GOM_E2BR3_ICSR_DATA_INSERT_MIG', 'End import', 'NA');
exception
    when others then
        v_errorstring := substr(sqlerrm, 1, 1000);
        gom_e2br3_proc_icsr_json_import_log('ERROR', 'GOM_E2BR3_ICSR_DATA_INSERT_MIG', 'Master ID: '
                                                                                       || p_master_id
                                                                                       || '. '
                                                                                       || v_errorstring, 'NA');

end gom_e2br3_icsr_data_insert_mig;
/

