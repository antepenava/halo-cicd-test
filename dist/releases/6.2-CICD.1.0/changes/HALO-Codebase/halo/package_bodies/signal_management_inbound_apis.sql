-- liquibase formatted sql
-- changeset HALO:1764324882452 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\signal_management_inbound_apis.sql
-- sqlcl_snapshot src/database/halo/package_bodies/signal_management_inbound_apis.sql:null:65d68e9ca297a8c5b7b8e010b89757935ef03bac:create

create or replace package body halo.signal_management_inbound_apis as

    function get_term_name_from_master_id (
        p_mq_master_id number,
        p_mq_revision  number
    ) return varchar2
    
    ---------------------------------------------
    --Purpose:          This function takes mq master id and mq revision and returns mq name stored in halo. More details in NVS-1424
    -- Input/Output:    p_mq_master_id: MQ Master ID, that we get from CVW Medical concepts for term LEVEL as 'MQ'
    --                  p_mq_revision: MQ Revision, that we get from CVW Medical Concepts for term LEVEL as 'MQ'
    ---------------------------------------------
     is
        l_wf_mq_id  number;
        v_term_name varchar2(255);
    begin
        begin
            select
                wf_id
            into l_wf_mq_id
            from
                halo.gom_wf
            where
                upper(wf_name) = upper('Medical Event Term Collections');

        exception
            when no_data_found then
                halo_db_logger.write_log('CRS',
                                         'HALO',
                                         'SIGNAL MANAGEMENT',
                                         'GET_TERM_NAME_FROM_MASTER_ID',
                                         4,
                                         'No data found for the L_WF_MQ_ID : '
                                         || l_wf_mq_id
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

        begin
            select
                child_char255_2
            into v_term_name
            from
                     gom_process_child gpc
                inner join gom_process_master gpm on ( gpc.child_id = gpm.master_id
                                                       and gpc.child_revision = gpm.revision )
            where
                    gpc.page_id = 291
                and gpm.master_id = p_mq_master_id
                and gpm.revision = p_mq_revision
                and gpm.master_wf_id = l_wf_mq_id;

        exception
            when others then
                halo_db_logger.write_log('CRS',
                                         'HALO',
                                         'SIGNAL MANAGEMENT',
                                         'GET_TERM_NAME_FROM_MASTER_ID',
                                         4,
                                         'No term name found for mq : '
                                         || l_wf_mq_id
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

        return v_term_name;
    exception
        when others then
            halo_db_logger.write_log('CRS',
                                     'HALO',
                                     'SIGNAL MANAGEMENT',
                                     'GET_TERM_NAME_FROM_MASTER_ID',
                                     4,
                                     'Err : '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end get_term_name_from_master_id;

    function get_crs_mstr_id_for_src_sys_ref (
        p_source_system_ref varchar2,
        p_wf_id             integer
    ) return number 
 
    ------------------------------------------------ 
    -- Purpose:            This function takes source system reference and workflow id as arguments and returns the master_id.  
    -- Input/Output:       P_SOURCE_SYSTEM_REF: Source system reference
    --                     P_WF_ID: Master workflow ID
    -- Changes:            1.0, 2023-09-27 Created (HB)
    --                     1.1, 2023-12-01 Exception Handing (Vaishnavi Ojha)
    --                     1.2 2024-02-09 Update AE/MH table insertion
    --                     1.3 2024-04-22 Changed gender and age group to ; separated multi value from single value.
    --                     1.4 2024-06-11 Update 2586 WF_ID hard coded value with L_WF_MQ_ID and update AE/MH ID's into number format
    --                     1.5 2024-06-17, Added header for traceability (HLP-9390)  
    --                     1.6 2024-12-13, AG, https://insife.atlassian.net/browse/HLP-10892 - Updated to mark all records as complete after import 
    ------------------------------------------------  
     is
        l_master_id number := 0;
        l_id_exists number := 0;
    begin
        halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GET_CRS_MSTR_ID_FOR_SRC_SYS_REF', 1,
                                 'START');
        halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GET_CRS_MSTR_ID_FOR_SRC_SYS_REF', 1,
                                 'P_SOURCE_SYSTEM_REF: '
                                 || p_source_system_ref
                                 || '. '
                                 || 'P_WF_ID'
                                 || p_wf_id);

        select
            count(*)
        into l_id_exists
        from
            gom_process_master
        where
                source_system_ref = p_source_system_ref
            and master_wf_id in ( p_wf_id )
            and current_revision = 1
            and rownum = 1;

        halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GET_CRS_MSTR_ID_FOR_SRC_SYS_REF', 1,
                                 'L_ID_EXISTS: '
                                 || l_id_exists
                                 || '.');

        if l_id_exists > 0 then
            begin
                select
                    master_id
                into l_master_id
                from
                    gom_process_master
                where
                        source_system_ref = p_source_system_ref
                    and master_wf_id in ( p_wf_id )
                    and current_revision = 1
                    and rownum = 1;

            exception
                when others then
                    halo_db_logger.write_log('CRS',
                                             'HALO',
                                             'SIGNAL MANAGEMENT',
                                             'GET_CRS_MSTR_ID_FOR_SRC_SYS_REF',
                                             4,
                                             'No data found for the SOURCE_SYSTEM_REF : '
                                             || p_source_system_ref
                                             || ' '
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace());
            end;
        else
            l_master_id := 0;
        end if;

        return l_master_id;
    exception
        when others then
            halo_db_logger.write_log('CRS',
                                     'HALO',
                                     'SIGNAL MANAGEMENT',
                                     'GET_CRS_MSTR_ID_FOR_SRC_SYS_REF',
                                     4,
                                     'Error in fetching master_id for SOURCE_SYSTEM_REF : '
                                     || p_source_system_ref
                                     || '  '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace());
    end get_crs_mstr_id_for_src_sys_ref;

    function gom_crs_data_insert_call (
        p_json_text in clob
    ) return varchar2 --NUMBER
    ------------------------------------------------ 
    -- Purpose:            This function takes CRS JSON structure as argument and parses it to store the values in respective data tables.  
    -- Input/Output:       p_json_text: JSON to parse
    -- Changes:            1.0, 2023-09-27 Created (HB)
    --                     1.1, 2023-12-01 Exception Handing (Vaishnavi Ojha)
    --                     1.2, 2024-01-30 Remove Type from GOM_MED_CONCEPTS table and add into GOM_CRS_SAFETY_TOPIC (Vaishnavi Ojha)
    --                     1.3, 2024-01-31 Replace SEARCH_FOR with CRSCOMMENT and removed SEARCH_DESCRIPTION in SafetyTopic (Vaishnavi Ojha)
    --                     1.4, 2024-0328 Apply check for AE/MH is ID is mising then do not insert the records and raise an exception (Vaishnavi Ojha)
    --                     1.5, 2024-03-29 Passing MQVersion in MASTER_URL column of GOM_PROCESS_MASTER for AE/MH (Vaishnavi Ojha)
    --                     1.6, 2024-07-4  If the medical concept is an MQ, the term name should be fetched from HALO NVS-1424 (Nikhil Jain)
    --                     1.7, 2024-07-10 All records should be loaded in as completed NVS-1443 (Vedran Katusic)
    --                     1.8, 2024-08-01 Risk Purpose 'UMC' is incorrect, instead read for 'UM' NVS-1473 (Nikhil Jain)
    --                     1.9, 2024-02-06 The gender (STP_GENDER) and age_group (STP_AGE_NAME) fields are received as json arrays. The code is updated to include the JSON as-is (that is, json-array formatted) and pass this downstream as comma-separated values.
    --                                     Extended term fields from 100 to 200 - STP_AE_TERM and STP_MH_TERM            
    ------------------------------------------------  
     is
     --PRAGMA AUTONOMOUS_TRANSACTION;
        v_json_text              clob;
        l_status                 clob;
        wf_crs_name              varchar2(300) := '';
        wf_therapy_name          varchar2(300) := '';
        wf_safetytopic_name      varchar2(300) := '';
        wf_adverse_event_name    varchar2(300) := '';
        v_crs_org_entity_id      number;
        wf_medical_history_name  varchar2(300) := '';
        l_crs_wf_id              integer;
        l_therapy_wf_id          integer;
        l_safetytopic_wf_id      integer;
        l_ae_wf_id               integer;
        l_mh_wf_id               integer;
        v_crs_name               varchar2(60);
        v_therapy_name           varchar2(60);
        v_errorstring            varchar2(2000);
        input_validation_ex exception;
        configuration_ex exception;
        v_existing_crs_master_id number := 0;
        v_existing_thp_master_id number := 0;
        v_existing_ae_master_id  number := 0;
        v_existing_mh_master_id  number := 0;
        v_existing_stp_master_id number := 0;
        v_crs_revision           number := 0;
        v_thp_revision           number := 0;
        v_ae_revision            number := 0;
        v_mh_revision            number := 0;
        v_stp_revision           number := 0;
        v_json_response          varchar2(4000);
        --NEWLY ADDED BY SH
        v_stp_master_id          number := 0;
        v_crs_master_id          number := 0;
        v_thp_master_id          number := 0;
        v_ae_master_id           number := 0;
        v_mh_master_id           number := 0;
        v_last_modified_date     timestamp := systimestamp;
        l_count                  number;
        l_count_ae               number;
        l_count_mh               number;
        rule_violation_ex exception;
        v_ae_count               number := 0;
        v_mht_count              number := 0;
        v_result                 varchar2(100);
        check_mq                 number := 0;                           ---THIS IS A KIND OF FLAG WHICH WILL CHECK IF THE RULE FOR MQ IS VIOLATED OR NOT IF YES THEN IT WILL HELP IN GETTING CUSTOM ERROR MESSAGE AT THE END OF THIS PROC
        l_wf_mq_id               number;
        v_mq_term_name           varchar2(255) := null;
    begin
        halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 1,
                                 'START : GOM_CRS_DATA_INSERT_CALL ');
        v_json_text := p_json_text;
        begin
            select
                wf_id
            into l_wf_mq_id
            from
                halo.gom_wf
            where
                upper(wf_name) = upper('Medical Event Term Collections');

        exception
            when no_data_found then
                halo_db_logger.write_log('CRS',
                                         'HALO',
                                         'SIGNAL MANAGEMENT',
                                         'GOM_CRS_DATA_INSERT_CALL',
                                         4,
                                         'No data found for the L_WF_MQ_ID : '
                                         || l_wf_mq_id
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());
        end;

        begin
            halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 1,
                                     'Setting session timezone as DBTIMEZONE');
            gom_set_session_tz;
        exception
            when others then
                v_errorstring := 'Error in setting session timezone'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
        end;

        begin
            wf_crs_name := gom_get_common_profile_value('CDM', 'CRS_WF_Name');
            select
                wf_id
            into l_crs_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_crs_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS_WF_Name under parameter CDM. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        begin
            wf_therapy_name := gom_get_common_profile_value('CDM', 'CRS-Therapy_WF_NAME');
            select
                wf_id
            into l_therapy_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_therapy_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS-Therapy_WF_NAME under parameter CDM. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        begin
            wf_safetytopic_name := gom_get_common_profile_value('CDM', 'CRS-SAFETY_TOPIC_WF_NAME');
            select
                wf_id
            into l_safetytopic_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_safetytopic_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS-SAFETY_TOPIC_WF_NAME under parameter CDM. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        begin
            wf_adverse_event_name := gom_get_common_profile_value('CDM', 'CRS-Adverse_Event_WF_NAME');
            select
                wf_id
            into l_ae_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_adverse_event_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS-Adverse_Event_WF_NAME under parameter CDM. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        begin
            select
                lv_charval2
            into v_crs_org_entity_id
            from
                gom_lv
            where
                    lv_charval1 = 'CDM'
                and lv_charval3 = 'CRS_ORG_ENTITY_ID';

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS_ORG_ENTITY_ID.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        begin
            wf_medical_history_name := gom_get_common_profile_value('CDM', 'CRS-Medical_History_WF_NAME');
            select
                wf_id
            into l_mh_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_medical_history_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for CRS-Medical_History_WF_NAME under parameter CDM. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise configuration_ex;
        end;

        for crs_rec in (
            select
                *
            from
                json_table ( v_json_text, '$[*]'
                    columns (
                        crs_name varchar2 ( 60 ) path '$.Name',
                        crs_active varchar2 ( 5 ) path '$.Active',--string array
                        crs_id varchar2 ( 60 ) path '$.Id',
                        crs_meddra_version varchar2 ( 8 ) path '$."MedDRA Version"',
                        therapy varchar2 ( 4000 char ) format json path '$.Therapy',
                        therapy_name varchar2 ( 60 ) path '$.Therapy.Name',
                        therapy_cvwid varchar2 ( 60 ) path '$.Therapy.CvwId',
                        therapy_comp_code varchar2 ( 60 ) path '$.Therapy.CompoundCode',
                        therapy_type varchar2 ( 12 ) path '$.Therapy.Type',
                        therapy_generic_name varchar2 ( 200 char ) format json path '$.Therapy.GenericNames',
                        safetytopics clob format json path '$.SafetyTopics'
                    )
                )
        ) loop        
 
            --v_crs_name := CRS_REC.THERAPY_PROJ_CODE;
            --v_therapy_name := CRS_REC.THERAPY_PROJ_IND;

            if crs_rec.crs_name is null
               or crs_rec.crs_id is null then
                l_status := 'Either CRS Name or CRS ID is missing.';
                dbms_output.put_line('L_STATUS' || l_status);
                raise input_validation_ex;
            end if;

            if
                crs_rec.therapy is not null
                and crs_rec.therapy_cvwid is null
            then
                l_status := 'Therapy_ID is missing';
                raise input_validation_ex;
            end if;

            select
                count(*)
            into l_count
            from
                json_table ( crs_rec.safetytopics, '$[*]'
                    columns (
                        stp_id varchar2 ( 60 ) path '$.Id'
                    )
                )
            where
                stp_id is null;

            if l_count > 0 then
                l_status := 'SafetyTopic_ID is missing';
                raise input_validation_ex;
            end if;
            select
                count(*)
            into l_count_ae
            from
                json_table ( v_json_text, '$.SafetyTopics.MedicalConcepts.AdverseEventTerms[*]'
                    columns (
                        id varchar2 ( 20 ) path '$.Id',
                        stp_ae_term varchar2 ( 200 ) path '$.Term'
                    )
                )
            where
                id is null
                and stp_ae_term is not null;

            if l_count_ae > 0 then
                l_status := 'AdverseEventTerms_ID is missing';
                raise input_validation_ex;
            end if;
            select
                count(*)
            into l_count_mh
            from
                json_table ( v_json_text, '$.SafetyTopics.MedicalConcepts.MedicalHistoryTerms[*]'
                    columns (
                        id varchar2 ( 20 ) path '$.Id',
                        stp_mh_term varchar2 ( 200 ) path '$.Term'
                    )
                )
            where
                id is null
                and stp_mh_term is not null;

            if l_count_mh > 0 then
                l_status := 'MedicalHistoryTerms_ID is missing';
                raise input_validation_ex;
            end if;
            begin
                v_existing_crs_master_id := get_crs_mstr_id_for_src_sys_ref(crs_rec.crs_id, l_crs_wf_id); -- find if there's any existing entry for CRS source system ref
            exception
                when others then
                    halo_db_logger.write_log('CRS',
                                             'HALO',
                                             'SIGNAL MANAGEMENT',
                                             'GOM_CRS_DATA_INSERT_CALL',
                                             4,
                                             'No entry found for CRS source system reference '
                                             || crs_rec.crs_id
                                             || ' with WF ID '
                                             || l_crs_wf_id
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace());
            end;

            begin
                v_existing_thp_master_id := get_crs_mstr_id_for_src_sys_ref(crs_rec.therapy_cvwid, l_therapy_wf_id); -- find if there's any existing entry for Therapy source system ref
            exception
                when others then
                    halo_db_logger.write_log('CRS',
                                             'HALO',
                                             'SIGNAL MANAGEMENT',
                                             'GOM_CRS_DATA_INSERT_CALL',
                                             4,
                                             'No entry found for Therapy source system reference '
                                             || crs_rec.therapy_cvwid
                                             || ' with WF ID '
                                             || l_therapy_wf_id
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace());
            end;

            begin --START gom_process_master new record
                if ( v_existing_crs_master_id = 0 ) -- entry for CRS in GPM
                 then
                    v_crs_revision := 1;
                    begin
                        gom_create_new_record(
                            p_parent_id      => null,
                            p_wf_coreprocess => 20,
                            p_org_dest_id    => null, --l_destination_master_id,   
                            p_orgentity_id   => v_crs_org_entity_id,
                            p_territory_id   => null,
                            p_product_id     => null,
                            p_title          => crs_rec.crs_name,
                            p_master_url     => null,--CRS_REC.AGREEMENTURLLINK,     
                            p_wf_id          => l_crs_wf_id,
                            p_description    => crs_rec.crs_name,
                            p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                            p_comments       => null,
                            p_new_record     => v_crs_master_id,
                            p_schedule       => 0,
                            p_contents       => null,
                            p_wf_task_id     => null,
                            p_source_id      => crs_rec.crs_id,--CRS_REC.AGREEMENTNUMBER,
                            p_source_notes   => null--LCRS_REC.AGREEMENTCOMMENTS
                        );

                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error in creating new CRS record in GOM_PROCESS_MASTER for CRS_ID'
                                                     || crs_rec.crs_id
                                                     || ' '
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());
                    end;

                    begin
                        update gom_process_master
                        set
                            master_approved_revision = 1,
                            master_workflow_complete = 1
                        where
                                master_id = v_crs_master_id
                            and revision = 1;

                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error in updationg MASTER_APPROVED_REVISION= 1 for CRS record in GOM_PROCESS_MASTER for CRS_ID'
                                                     || crs_rec.crs_id
                                                     || ' '
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());
                    end;

                else
                    v_crs_master_id := v_existing_crs_master_id;
                    v_crs_revision := master.create_new_revision(v_crs_master_id); -- create a new record with up-versioned revision
                    update gom_process_master
                    set
                        master_title = crs_rec.crs_name,
                        master_description = crs_rec.crs_name,
                        source_system_ref = crs_rec.crs_id,
                        master_approved_revision = 1,
                        master_workflow_complete = 1
                    where
                            master_id = v_crs_master_id
                        and revision = v_crs_revision;

                end if; -- end if of V_EXISTING_CRS_MASTER_ID = 0

                halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 1,
                                         'CRS record created for CRS_ID'
                                         || crs_rec.crs_id
                                         || '. Master_id:'
                                         || v_crs_master_id);

                update gom_process_master
                set
                    master_deactivated =
                        case
                            when crs_rec.crs_active = 'true' then
                                0
                            else
                                1
                        end
                where
                        master_id = v_crs_master_id
                    and revision = v_crs_revision;

                if ( v_existing_thp_master_id = 0 ) -- entry for therapy in GPM

                 then
                    v_thp_revision := 1;
                    begin
                        gom_create_new_record(
                            p_parent_id      => null,
                            p_wf_coreprocess => 20,
                            p_org_dest_id    => null, --l_destination_master_id,   
                            p_orgentity_id   => v_crs_org_entity_id,
                            p_territory_id   => null,
                            p_product_id     => null,
                            p_title          => crs_rec.therapy_name,
                            p_master_url     => null,--CRS_REC.AGREEMENTURLLINK,     
                            p_wf_id          => l_therapy_wf_id,
                            p_description    => crs_rec.therapy_name,
                            p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                            p_comments       => null,
                            p_new_record     => v_thp_master_id,
                            p_schedule       => 0,
                            p_contents       => null,
                            p_wf_task_id     => null,
                            p_source_id      => crs_rec.therapy_cvwid,--CRS_REC.AGREEMENTNUMBER,
                            p_source_notes   => null--LCRS_REC.AGREEMENTCOMMENTS
                        );

                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error in creating new Therapy record in GOM_PROCESS_MASTER for THERAPY_ID'
                                                     || crs_rec.therapy_cvwid
                                                     || ' '
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());
                    end;

                    begin
                        update gom_process_master
                        set
                            master_approved_revision = 1,
                            master_workflow_complete = 1
                        where
                                master_id = v_thp_master_id
                            and revision = 1;

                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error in updationg MASTER_APPROVED_REVISION= 1 for Therapy record in GOM_PROCESS_MASTER for CRS_ID'
                                                     || crs_rec.crs_id
                                                     || ' '
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());
                    end;

                else
                    v_thp_master_id := v_existing_thp_master_id;
                    v_thp_revision := master.create_new_revision(v_thp_master_id); -- create a new record with up-versioned revision
                    update gom_process_master
                    set
                        master_title = crs_rec.therapy_name,
                        master_description = crs_rec.therapy_name,
                        source_system_ref = crs_rec.therapy_cvwid,
                        master_approved_revision = 1
                    where
                            master_id = v_thp_master_id
                        and revision = v_thp_revision;

                end if;

                update gom_process_master
                set
                    master_workflow_complete = 1
                where
                        master_id = v_thp_master_id
                    and revision = v_thp_revision; --NVS-1443 All records should be loaded in as completed
                begin
                    insert into gom_process_master_linked_records (
                        master_id,
                        revision,
                        linked_master_id,
                        linked_revision,
                        reason
                    ) values ( v_crs_master_id,
                               v_crs_revision,
                               v_thp_master_id,
                               v_thp_revision,
                               'THERAPY' );

                exception
                    when others then
                        halo_db_logger.write_log('CRS',
                                                 'HALO',
                                                 'SIGNAL MANAGEMENT',
                                                 'GOM_CRS_DATA_INSERT_CALL',
                                                 4,
                                                 'Error in inserting new CRS and Therapy entry in GOM_PROCESS_MASTER_LINKED_RECORDS for CRS_ID : '
                                                 || v_crs_master_id
                                                 || ', Therapy_ID : '
                                                 || v_thp_master_id
                                                 || sqlerrm
                                                 || dbms_utility.format_error_backtrace());
                end;

                for thrpy_rec in (
                    select
                        *
                    from
                        json_table ( crs_rec.therapy, '$[*]'
                            columns (
                                therapy_name varchar2 ( 60 ) path '$.Name',
                                therapy_cvwid varchar2 ( 60 ) path '$.CvwId',
                                therapy_comp_code varchar2 ( 60 ) path '$.CompoundCode',
                                therapy_type varchar2 ( 12 ) path '$.Type',
                                therapy_generic_name varchar2 ( 200 char ) format json path '$.GenericNames',
                                projectcodeindications varchar2 ( 2000 char ) format json path '$.ProjectCodeIndications'
                            )
                        )
                ) loop
                        -- entry in gom_therapy for therapy details
                        --vdummy:=THRPY_REC.ProjectCodeIndications;
                    begin
                        insert into gom_therapy (
                            id,
                            master_id,
                            revision,
                            compound_code,
                            therapy_type,
                            therapy_name,
                            generic_name
                        ) values ( halo.gom_therapy_seq.nextval,
                                   v_thp_master_id,
                                   v_thp_revision,
                                   thrpy_rec.therapy_comp_code,
                                   thrpy_rec.therapy_type,
                                   thrpy_rec.therapy_name,
                                   trim(replace(
                                       rtrim(
                                           ltrim(thrpy_rec.therapy_generic_name, '["'),
                                           '"]'
                                       ),
                                       '","',
                                       ';'
                                   )) );
                 --       COMMIT;
                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error: Cannot insert data into GOM_THERAPY.'
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());

                            rollback;
                    end;
                        -- entry in gom_linked_products from therapy
                    begin
                        for thp_proj_rec in (
                            select
                                *
                            from
                                json_table ( thrpy_rec.projectcodeindications, '$[*]'
                                    columns (
                                        therapy_proj_code varchar2 ( 60 char ) path '$.Code',
                                        therapy_proj_ind varchar2 ( 2000 char ) format json path '$.Indications'
                                    )
                                )
                        ) loop
                            begin
                                insert into gom_linked_products (
                                    linked_product_id,
                                    linked_master_id,
                                    linked_revision,
                                    prod_code,
                                    indication_name
                                ) values ( halo.gom_linked_products_seq.nextval,
                                           v_thp_master_id,
                                           v_thp_revision,
                                           thp_proj_rec.therapy_proj_code,
                                           trim(replace(
                                               rtrim(
                                                   ltrim(thp_proj_rec.therapy_proj_ind, '["'),
                                                   '"]'
                                               ),
                                               '","',
                                               ';'
                                           )) );

                            exception
                                when others then
                                    halo_db_logger.write_log('CRS',
                                                             'HALO',
                                                             'SIGNAL MANAGEMENT',
                                                             'GOM_CRS_DATA_INSERT_CALL',
                                                             4,
                                                             'Error: Cannot insert data into GOM_LINKED_PRODUCTS.'
                                                             || sqlerrm
                                                             || dbms_utility.format_error_backtrace());
                            end;
                        end loop;
                   --         COMMIT;
                    exception
                        when others then
                            halo_db_logger.write_log('CRS',
                                                     'HALO',
                                                     'SIGNAL MANAGEMENT',
                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                     4,
                                                     'Error: Unhandled error for PROJECTCODEINDICATIONS loop.'
                                                     || sqlerrm
                                                     || dbms_utility.format_error_backtrace());

                            rollback;
                    end;

                end loop;
 
                -- entry in gom_process_master for safetytopics
                begin
                    for stp_rec in (
                        select
                            *
                        from
                            json_table ( crs_rec.safetytopics, '$[*]'
                                columns (
                                    stp_id varchar2 ( 60 ) path '$.Id',
                                    stp_version varchar2 ( 10 ) path '$.Version',
                                    stp_name varchar2 ( 500 ) path '$.Name',
                                    stp_soc varchar2 ( 2000 ) path '$.SOC',
                                    stp_crs_cmnt varchar2 ( 2000 ) path '$.CrsComment',
                                    stp_adr varchar2 ( 9 ) path '$.ADR', -- adr_confirmed
                                    stp_addi_ins_1 varchar2 ( 2000 ) path '$.AdditionalInstructions',
                                    stp_gender varchar2 ( 200 ) format json path '$.MedicalConcepts.ExtraDefinition.Gender', -- pass downstream as list
                                    stp_age_name varchar2 ( 200 ) format json path '$.MedicalConcepts.ExtraDefinition.Age.Name', -- pass downstream as list
                                    stp_age_min number path '$.MedicalConcepts.ExtraDefinition.Age.Min',
                                    stp_age_max number path '$.MedicalConcepts.ExtraDefinition.Age.Max',
                                    stp_age_unit varchar2 ( 6 ) path '$.MedicalConcepts.ExtraDefinition.Age.Unit',
                                    stp_risk_p varchar ( 500 ) format json path '$.RiskPurpose',
                                    stp_ass_project_code varchar ( 2000 ) format json path '$.AssignedProjectCode',
                                    stp_med_concepts clob format json path '$.MedicalConcepts',
                                    stp_domain_name varchar2 ( 7 ) path '$.DomainName'
                                )
                            )
                    ) loop
                            --vdummy:=STP_REC.STP_ID || ' ' || STP_REC.STP_ASS_PROJECT_CODE || '#' || vdummy;

                        begin
                            v_existing_stp_master_id := get_crs_mstr_id_for_src_sys_ref(stp_rec.stp_id, l_safetytopic_wf_id); -- find if there's any existing entry for SafetyTopic source system ref
                        exception
                            when others then
                                halo_db_logger.write_log('CRS',
                                                         'HALO',
                                                         'SIGNAL MANAGEMENT',
                                                         'GOM_CRS_DATA_INSERT_CALL',
                                                         4,
                                                         'No entry found for Safety Topic source system reference :'
                                                         || stp_rec.stp_id
                                                         || ''
                                                         || sqlerrm
                                                         || dbms_utility.format_error_backtrace());
                        end;

                        if ( v_existing_stp_master_id = 0 ) then
                            v_stp_revision := 1;
                            begin
                                gom_create_new_record(
                                    p_parent_id      => null,
                                    p_wf_coreprocess => 20,
                                    p_org_dest_id    => null, --l_destination_master_id,   
                                    p_orgentity_id   => v_crs_org_entity_id,
                                    p_territory_id   => null,
                                    p_product_id     => null,
                                    p_title          => stp_rec.stp_name,
                                    p_master_url     => null,--CRS_REC.AGREEMENTURLLINK,     
                                    p_wf_id          => l_safetytopic_wf_id,
                                    p_description    => stp_rec.stp_name,
                                    p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                                    p_comments       => null,
                                    p_new_record     => v_stp_master_id,
                                    p_schedule       => 0,
                                    p_contents       => null,
                                    p_wf_task_id     => null,
                                    p_source_id      => stp_rec.stp_id,--CRS_REC.AGREEMENTNUMBER,
                                    p_source_notes   => null--LCRS_REC.AGREEMENTCOMMENTS
                                );

                            exception
                                when others then
                                    halo_db_logger.write_log('CRS',
                                                             'HALO',
                                                             'SIGNAL MANAGEMENT',
                                                             'GOM_CRS_DATA_INSERT_CALL',
                                                             4,
                                                             'Error in creating new Safety Topic record in GOM_PROCESS_MASTER for STP_ID'
                                                             || stp_rec.stp_id
                                                             || ''
                                                             || sqlerrm
                                                             || dbms_utility.format_error_backtrace());
                            end;

                            begin
                                update gom_process_master
                                set
                                    master_approved_revision = 1,
                                    master_workflow_complete = 1
                                where
                                        master_id = v_stp_master_id
                                    and revision = 1;

                            exception
                                when others then
                                    halo_db_logger.write_log('CRS',
                                                             'HALO',
                                                             'SIGNAL MANAGEMENT',
                                                             'GOM_CRS_DATA_INSERT_CALL',
                                                             4,
                                                             'Error in updating MASTER_APPROVED_REVISION= 1 for Safety record in GOM_PROCESS_MASTER for CRS_ID'
                                                             || crs_rec.crs_id
                                                             || ' '
                                                             || sqlerrm
                                                             || dbms_utility.format_error_backtrace());
                            end;

                        else
                            v_stp_master_id := v_existing_stp_master_id;
                            v_stp_revision := master.create_new_revision(v_existing_stp_master_id); -- create a new record with up-versioned revision                            
                            update gom_process_master
                            set
                                master_title = stp_rec.stp_name,
                                master_description = stp_rec.stp_name,
                                source_system_ref = stp_rec.stp_id,
                                master_approved_revision = 1,
                                master_workflow_complete = 1
                            where
                                    master_id = v_stp_master_id
                                and revision = v_stp_revision;

                        end if;

                        begin
                            insert into gom_process_master_linked_records (
                                master_id,
                                revision,
                                linked_master_id,
                                linked_revision,
                                reason
                            ) values ( v_crs_master_id,
                                       v_crs_revision,
                                       v_stp_master_id,
                                       v_stp_revision,
                                       'SAFETYTOPIC' );
                    --        commit;
                        exception
                            when others then
                                halo_db_logger.write_log('CRS',
                                                         'HALO',
                                                         'SIGNAL MANAGEMENT',
                                                         'GOM_CRS_DATA_INSERT_CALL',
                                                         4,
                                                         'Error in inserting new CRS and existing SafetyTopic with upversioned revision entry in GOM_PROCESS_MASTER_LINKED_RECORDS for CRS_ID : '
                                                         || v_crs_master_id
                                                         || ', STP_ID : '
                                                         || v_stp_master_id
                                                         || sqlerrm
                                                         || dbms_utility.format_error_backtrace());

                                rollback;
                        end;
                        -- entry in gom_safety_topic for safetytopic details
                        begin
                            insert into gom_safety_topic (
                                topic_id,
                                master_id,
                                revision,
                                safety_topic_name,
                                incoming_version,
                                gender,
                                age_group,
                                age_min,
                                age_max,
                                age_unit,
                                crscomment,
--                                SEARCH_DESCRIPTION,
                                user_soc,
                                domain_name,
                                adr_confirmed,
                                additional_instructions,
                                rk_dspp,
                                rk_psur,
                                rk_rmp,
                                rk_ib,
                                rk_cds,
                                rk_umc,
                                rk_smpc,
                                rk_uspi,
                                rk_dsur,
                                rk_mi,
                                rk_os,
                                rk_jppi,
                                rk_other1,
                                rk_other2
                            ) values ( halo.gom_safety_topic_seq.nextval,
                                       v_stp_master_id,
                                       v_stp_revision,
                                       stp_rec.stp_name,
                                       stp_rec.stp_version,
                                       trim(replace(
                                           rtrim(
                                               ltrim(stp_rec.stp_gender, '["'),
                                               '"]'
                                           ),
                                           '","',
                                           ';'
                                       )), -- Pass downstream as comma-separated list
                                       trim(replace(
                                           rtrim(
                                               ltrim(stp_rec.stp_age_name, '["'),
                                               '"]'
                                           ),
                                           '","',
                                           ';'
                                       )),-- Pass downstream as comma-separated list
                                       stp_rec.stp_age_min,
                                       stp_rec.stp_age_max,
                                       stp_rec.stp_age_unit,
                                       stp_rec.stp_crs_cmnt, 
--                                STP_REC.STP_ADDI_INS_2,
                                       stp_rec.stp_soc,
                                       stp_rec.stp_domain_name,
                                       case upper(stp_rec.stp_adr)
                                           when 'CONFIRMED' then
                                               1
                                           when 'TENTATIVE' then
                                               0
                                           when null        then
                                               null
                                       end,
--                                STP_REC.STP_OTH_SRCH_DET,
                                       stp_rec.stp_addi_ins_1, --aditional instructions
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%DSPP%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%PSUR%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%RMP%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%IB%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%CDS%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%UM%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%SMPC%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%USPI%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%DSUR%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%MI%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%OS%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%JPPI%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%OTHER1%' then
                                               1
                                           else
                                               0
                                       end,
                                       case
                                           when upper(stp_rec.stp_risk_p) like '%OTHER2%' then
                                               1
                                           else
                                               0
                                       end
                            );

                        exception
                            when others then
                                halo_db_logger.write_log('CRS',
                                                         'HALO',
                                                         'SIGNAL MANAGEMENT',
                                                         'GOM_CRS_DATA_INSERT_CALL',
                                                         4,
                                                         'Error: Cannot insert data into GOM_SAFETY_TOPIC.'
                                                         || sqlerrm
                                                         || dbms_utility.format_error_backtrace());
                        end;

                        for i in (
                            select --STP_PRJ_CODE.STP_ID_REF, 
                                trim(regexp_substr(
                                    trim(replace(
                                        rtrim(
                                            ltrim(stp_rec.stp_ass_project_code, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ';'
                                    )),
                                    '[^;]+',
                                    1,
                                    level
                                )) as stp_ass_prj_code
                            from
                                dual
                            connect by
                                regexp_substr(
                                    trim(replace(
                                        rtrim(
                                            ltrim(stp_rec.stp_ass_project_code, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ';'
                                    )),
                                    '[^;]+',
                                    1,
                                    level
                                ) is not null
                        ) loop
                            begin
                                                --IF (STP_REC.STP_ID = STP_PRJ_CODE.STP_ID_REF) THEN
                                insert into gom_linked_products (
                                    linked_product_id,
                                    linked_master_id,
                                    linked_revision,
                                    prod_code,
                                    indication_name
                                ) values ( halo.gom_linked_products_seq.nextval,
                                           v_stp_master_id,
                                           v_stp_revision,
                                           i.stp_ass_prj_code,
                                           null );
                                                --END IF;
                                                --vdummy:=i.STP_ASS_PRJ_CODE || '.' || vdummy;
                            exception
                                when others then
                                    halo_db_logger.write_log('CRS',
                                                             'HALO',
                                                             'SIGNAL MANAGEMENT',
                                                             'GOM_CRS_DATA_INSERT_CALL',
                                                             4,
                                                             'Error: Cannot insert data into GOM_LINKED_PRODUCTS.'
                                                             || sqlerrm
                                                             || dbms_utility.format_error_backtrace());
                            end;
                        end loop; -- end of i loop
                                -- end of gom_linked_products for safetytopics products
                                --entry in term_level_x_collection for safetytopics event terms

                        for stp_medc_rec in (
                            select
                                *
                            from
                                json_table (
                                            --v_json_text,'$.SafetyTopics[*]'             
                                 stp_rec.stp_med_concepts, '$.AdverseEventTerms[*]'
                                    columns (
                                        stp_ae_term varchar2 ( 200 ) path '$.Term', -- TERM
                                        stp_ae_level varchar2 ( 4 ) path '$.Level', -- TERM_LEVEL
                                        stp_ae_mq_ver varchar2 ( 20 ) path '$.MQVersion', --MQ_VERSION
                                        stp_ae_scope varchar2 ( 6 ) path '$.Scope', -- TERM_SCOPE
                                        stp_ae_id number path '$.Id', -- TERM_ID
                                        stp_ae_cvw_id varchar2 ( 60 ) path '$.CvwId' -- SOURCE_SYSTEM_REF
                                    )
                                )
                        ) loop
                            -- Making term name as NULL for each loop run
                            v_mq_term_name := null;
                            begin
                                v_existing_ae_master_id := get_crs_mstr_id_for_src_sys_ref(stp_medc_rec.stp_ae_id, l_ae_wf_id); -- find if there's any existing entry for Therapy source system ref
                            exception
                                when others then
                                    halo_db_logger.write_log('CRS',
                                                             'HALO',
                                                             'SIGNAL MANAGEMENT',
                                                             'GOM_CRS_DATA_INSERT_CALL',
                                                             4,
                                                             'No entry found for Therapy source system reference '
                                                             || stp_medc_rec.stp_ae_id
                                                             || ' with WF ID '
                                                             || l_ae_wf_id
                                                             || sqlerrm
                                                             || chr(13)
                                                             || chr(10)
                                                             || dbms_utility.format_error_backtrace());
                            end;

                            halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 1,
                                                     'Check stp_aE_id: ' || stp_medc_rec.stp_ae_id);
                            --below added if else was added to add a check for MQ Master_id in case level is MQ for adverse events JIRA NVS 948
                            select
                                count(*)
                            into v_ae_count
                            from
                                gom_process_master
                            where
                                    master_id = stp_medc_rec.stp_ae_id
                                and master_wf_id = l_wf_mq_id;

                            if
                                stp_medc_rec.stp_ae_level = 'MQ'
                                and v_ae_count = 0
                            then
                                v_crs_master_id := 0;
                                v_crs_revision := 0;
                                l_status := 'MQ TERM ID NOT PRESENT FOR AdverseEventTerms';
                                check_mq := 1;
                                rollback;
                                raise rule_violation_ex;
                            elsif (
                                stp_medc_rec.stp_ae_level = 'MQ'
                                and v_ae_count > 0
                            )
                            or stp_medc_rec.stp_ae_level <> 'MQ' then
                                if ( stp_medc_rec.stp_ae_level = 'MQ' ) then
                                    v_mq_term_name := get_term_name_from_master_id(stp_medc_rec.stp_ae_id, to_number(stp_medc_rec.stp_ae_mq_ver
                                    ));
                                end if;

                                if ( v_existing_ae_master_id = 0 ) -- entry for Adverse EVENT in GPM

                                 then
                                    v_ae_revision := 1;
                                    begin
                                        gom_create_new_record(
                                            p_parent_id      => null,
                                            p_wf_coreprocess => 20,
                                            p_org_dest_id    => null, --l_destination_master_id,   
                                            p_orgentity_id   => v_crs_org_entity_id,
                                            p_territory_id   => null,
                                            p_product_id     => null,
                                            p_title          => nvl(v_mq_term_name, stp_medc_rec.stp_ae_term),
                                            p_master_url     => stp_medc_rec.stp_ae_mq_ver,--CRS_REC.AGREEMENTURLLINK,     
                                            p_wf_id          => l_ae_wf_id,
                                            p_description    => stp_medc_rec.stp_ae_level,
                                            p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                                            p_comments       => null,
                                            p_new_record     => v_ae_master_id,
                                            p_schedule       => 0,
                                            p_contents       => null, --STP_MEDC_REC.STP_AE_MQ_VER,
                                            p_wf_task_id     => null,
                                            p_source_id      => stp_medc_rec.stp_ae_id,--CRS_REC.AGREEMENTNUMBER,
                                            p_source_notes   => null--LCRS_REC.AGREEMENTCOMMENTS
                                        );

                                    exception
                                        when others then
                                            halo_db_logger.write_log('CRS',
                                                                     'HALO',
                                                                     'SIGNAL MANAGEMENT',
                                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                                     4,
                                                                     'Error in creating new Adverse Event record in GOM_PROCESS_MASTER for AE_TERM_NAME'
                                                                     || stp_medc_rec.stp_ae_term
                                                                     || ' '
                                                                     || sqlerrm
                                                                     || dbms_utility.format_error_backtrace());
                                    end;

                                    begin
                                        update gom_process_master
                                        set
                                            master_approved_revision = 1,
                                            master_workflow_complete = 1
                                        where
                                                master_id = v_ae_master_id
                                            and revision = 1;

                                    exception
                                        when others then
                                            halo_db_logger.write_log('CRS',
                                                                     'HALO',
                                                                     'SIGNAL MANAGEMENT',
                                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                                     4,
                                                                     'Error in updationg MASTER_APPROVED_REVISION= 1 for Therapy record in GOM_PROCESS_MASTER for AE_TERM_NAME'
                                                                     || stp_medc_rec.stp_ae_term
                                                                     || ' '
                                                                     || sqlerrm
                                                                     || dbms_utility.format_error_backtrace());
                                    end;

                                else
                                    v_ae_master_id := v_existing_ae_master_id;
                                    v_ae_revision := master.create_new_revision(v_ae_master_id); -- create a new record with up-versioned revision
                                    update gom_process_master
                                    set
                                        master_title = nvl(v_mq_term_name, stp_medc_rec.stp_ae_term),
                                        master_description = stp_medc_rec.stp_ae_level,
                                        source_system_ref = stp_medc_rec.stp_ae_id,
                                        master_approved_revision = 1,
                                        master_workflow_complete = 1
                                    where
                                            master_id = v_ae_master_id
                                        and revision = v_ae_revision;

                                end if;
--TODO
                                begin
                                    insert into gom_process_master_linked_records (
                                        master_id,
                                        revision,
                                        linked_master_id,
                                        linked_revision,
                                        reason
                                    ) values ( v_stp_master_id,
                                               v_stp_revision,
                                               v_ae_master_id,
                                               v_ae_revision,
                                               'ADVERSE_EVENT' );

                                exception
                                    when others then
                                        halo_db_logger.write_log('CRS',
                                                                 'HALO',
                                                                 'SIGNAL MANAGEMENT',
                                                                 'GOM_CRS_DATA_INSERT_CALL',
                                                                 4,
                                                                 'Error in inserting new CRS and existing SafetyTopic with upversioned revision entry in GOM_PROCESS_MASTER_LINKED_RECORDS for STP_ID : '
                                                                 || v_stp_master_id
                                                                 || ', AE_ID : '
                                                                 || v_ae_master_id
                                                                 || sqlerrm
                                                                 || dbms_utility.format_error_backtrace());
                                end;

                                begin
                                                --IF (STP_REC.STP_ID = STP_MEDC_REC.STP_AE_ID_REF) THEN -- insert AE entries
                                    insert into term_level_x_collection (
                                        collection_id,
                                        collection_revision,
                                        term_name,
                                        code,
                                        term_level,
                                        selection_type,
                                        last_modified_date,
                                        path,
                                        category,
                                        scope,
                                        weight
                                    ) values ( v_ae_master_id,
                                               v_ae_revision,
                                               nvl(v_mq_term_name, stp_medc_rec.stp_ae_term),
                                               stp_medc_rec.stp_ae_id,
                                               stp_medc_rec.stp_ae_level,
                                               null,
                                               v_last_modified_date,
                                               crs_rec.crs_meddra_version,
                                               null,
                                               stp_medc_rec.stp_ae_scope,
                                               null );
                                                --END IF; -- end of insert AE entries
                                exception
                                    when others then
                                        halo_db_logger.write_log('CRS',
                                                                 'HALO',
                                                                 'SIGNAL MANAGEMENT',
                                                                 'GOM_CRS_DATA_INSERT_CALL',
                                                                 4,
                                                                 'Error: Cannot insert data into term_level_x_collection for ADVERSE_EVENT_TERMS'
                                                                 || sqlerrm
                                                                 || dbms_utility.format_error_backtrace());
                                end;

                            end if;

                        end loop; -- end of STP_MEDC_REC loop
                        for stp_medc_rec in (
                            select
                                *
                            from
                                json_table (
                                            --v_json_text,'$.SafetyTopics[*]'             
                                 stp_rec.stp_med_concepts, '$.MedicalHistoryTerms[*]'
                                    columns (
                                        stp_mh_term varchar2 ( 200 ) path '$.Term',
                                        stp_mh_level varchar2 ( 4 ) path '$.Level',
                                        stp_mh_mq_ver varchar2 ( 20 ) path '$.MQVersion',
                                        stp_mh_scope varchar2 ( 6 ) path '$.Scope',
                                        stp_mh_id number path '$.Id',
                                        stp_mh_cvw_id varchar2 ( 60 ) path '$.CvwId'
                                    )
                                )
                        ) loop   
                            -- Making term name as NULL for each loop run
                            v_mq_term_name := null;
                            begin
                                v_existing_mh_master_id := get_crs_mstr_id_for_src_sys_ref(stp_medc_rec.stp_mh_id, l_mh_wf_id); -- find if there's any existing entry for Therapy source system ref
                            exception
                                when others then
                                    halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                                             'No entry found for Therapy source system reference '
                                                             || stp_medc_rec.stp_mh_id
                                                             || ' with WF ID '
                                                             || l_mh_wf_id);
                            end;
 
 
 
                            --below added if else was added to add a check for MQ Master_id in case level is MQ for MedicalHistoryTerms JIRA NVS 948
                            select
                                count(*)
                            into v_mht_count
                            from
                                gom_process_master
                            where
                                    master_id = stp_medc_rec.stp_mh_id
                                and master_wf_id = l_wf_mq_id;

                            if
                                stp_medc_rec.stp_mh_level = 'MQ'
                                and v_mht_count = 0
                            then
                                v_crs_master_id := 0;
                                v_crs_revision := 0;
                                l_status := 'MQ TERM ID NOT PRESENT FOR MedicalHistoryTerms';
                                check_mq := 1;
                                rollback;
                                raise rule_violation_ex;
                            elsif (
                                stp_medc_rec.stp_mh_level = 'MQ'
                                and v_mht_count > 0
                            )
                            or stp_medc_rec.stp_mh_level <> 'MQ' then
                                if ( stp_medc_rec.stp_mh_level = 'MQ' ) then
                                    v_mq_term_name := get_term_name_from_master_id(stp_medc_rec.stp_mh_id, to_number(stp_medc_rec.stp_mh_mq_ver
                                    ));
                                end if;

                                if ( v_existing_mh_master_id = 0 ) -- entry for Adverse EVENT in GPM

                                 then
                                    v_mh_revision := 1;
                                    begin
                                        gom_create_new_record(
                                            p_parent_id      => null,
                                            p_wf_coreprocess => 20,
                                            p_org_dest_id    => null, --l_destination_master_id,   
                                            p_orgentity_id   => v_crs_org_entity_id,
                                            p_territory_id   => null,
                                            p_product_id     => null,
                                            p_title          => nvl(v_mq_term_name, stp_medc_rec.stp_mh_term),
                                            p_master_url     => stp_medc_rec.stp_mh_mq_ver,--CRS_REC.AGREEMENTURLLINK,     
                                            p_wf_id          => l_mh_wf_id,
                                            p_description    => stp_medc_rec.stp_mh_level,
                                            p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                                            p_comments       => null,
                                            p_new_record     => v_mh_master_id,
                                            p_schedule       => 0,
                                            p_contents       => null, --STP_MEDC_REC.STP_MH_MQ_VER,
                                            p_wf_task_id     => null,
                                            p_source_id      => stp_medc_rec.stp_mh_id,--CRS_REC.AGREEMENTNUMBER,
                                            p_source_notes   => null--LCRS_REC.AGREEMENTCOMMENTS
                                        );

                                    exception
                                        when others then
                                            halo_db_logger.write_log('CRS',
                                                                     'HALO',
                                                                     'SIGNAL MANAGEMENT',
                                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                                     4,
                                                                     'Error in creating new Adverse Event record in GOM_PROCESS_MASTER for MH_TERM_NAME'
                                                                     || stp_medc_rec.stp_mh_term
                                                                     || ' '
                                                                     || sqlerrm
                                                                     || dbms_utility.format_error_backtrace());
                                    end;

                                    begin
                                        update gom_process_master
                                        set
                                            master_approved_revision = 1,
                                            master_workflow_complete = 1
                                        where
                                                master_id = v_mh_master_id
                                            and revision = 1;

                                    exception
                                        when others then
                                            halo_db_logger.write_log('CRS',
                                                                     'HALO',
                                                                     'SIGNAL MANAGEMENT',
                                                                     'GOM_CRS_DATA_INSERT_CALL',
                                                                     4,
                                                                     'Error in updationg MASTER_APPROVED_REVISION= 1 for Therapy record in GOM_PROCESS_MASTER for MH_TERM_NAME'
                                                                     || stp_medc_rec.stp_mh_term
                                                                     || ' '
                                                                     || sqlerrm
                                                                     || dbms_utility.format_error_backtrace());
                                    end;

                                else
                                    v_mh_master_id := v_existing_mh_master_id;
                                    v_mh_revision := master.create_new_revision(v_mh_master_id); -- create a new record with up-versioned revision
                                    update gom_process_master
                                    set
                                        master_title = nvl(v_mq_term_name, stp_medc_rec.stp_mh_term),
                                        master_description = stp_medc_rec.stp_mh_level,
                                        source_system_ref = stp_medc_rec.stp_mh_id,
                                        master_approved_revision = 1,
                                        master_workflow_complete = 1
                                    where
                                            master_id = v_mh_master_id
                                        and revision = v_mh_revision;

                                end if;
                        --TODO
                                begin
                                    insert into gom_process_master_linked_records (
                                        master_id,
                                        revision,
                                        linked_master_id,
                                        linked_revision,
                                        reason
                                    ) values ( v_stp_master_id,
                                               v_stp_revision,
                                               v_mh_master_id,
                                               v_mh_revision,
                                               'MEDICAL_HISTORY' );

                                exception
                                    when others then
                                        halo_db_logger.write_log('CRS',
                                                                 'HALO',
                                                                 'SIGNAL MANAGEMENT',
                                                                 'GOM_CRS_DATA_INSERT_CALL',
                                                                 4,
                                                                 'Error in inserting new CRS and existing SafetyTopic with upversioned revision entry in GOM_PROCESS_MASTER_LINKED_RECORDS for STP_ID : '
                                                                 || v_stp_master_id
                                                                 || ', MH_ID : '
                                                                 || v_mh_master_id
                                                                 || sqlerrm
                                                                 || dbms_utility.format_error_backtrace());
                                end;

                                begin
                                 --IF (STP_REC.STP_ID = STP_MEDC_REC.STP_MH_ID_REF) THEN -- insert MH entries
                                    insert into term_level_x_collection (
                                        collection_id,
                                        collection_revision,
                                        term_name,
                                        code,
                                        term_level,
                                        selection_type,
                                        last_modified_date,
                                        path,
                                        category,
                                        scope,
                                        weight
                                    ) values ( v_mh_master_id,
                                               v_mh_revision,
                                               nvl(v_mq_term_name, stp_medc_rec.stp_mh_term),
                                               stp_medc_rec.stp_mh_id,
                                               stp_medc_rec.stp_mh_level,
                                               null,
                                               v_last_modified_date,
                                               crs_rec.crs_meddra_version,
                                               null,
                                               stp_medc_rec.stp_mh_scope,
                                               null );
                                            --END IF; -- end of insert MH entries
                                exception
                                    when others then
                                        halo_db_logger.write_log('CRS',
                                                                 'HALO',
                                                                 'SIGNAL MANAGEMENT',
                                                                 'GOM_CRS_DATA_INSERT_CALL',
                                                                 4,
                                                                 'Error: Cannot insert data into term_level_x_collection for MEDICAL_HISTORY_TERMS'
                                                                 || sqlerrm
                                                                 || dbms_utility.format_error_backtrace());
                                end;

                            end if;

                        end loop; -- end of STP_MEDC_REC loop
 
                     --   COMMIT;
                    end loop; -- end of STP_rec loop
                --END IF; -- end if of v_new_stp_master_id = 0
                end;

                commit;    ---AFTER COMMENTING ALL ABOVE COMMITS THIS WILL BE OUR FIRST AND FINAL COMMIT
            exception
                when others then
                    halo_db_logger.write_log('CRS',
                                             'HALO',
                                             'SIGNAL MANAGEMENT',
                                             'GOM_CRS_DATA_INSERT_CALL',
                                             4,
                                             'Error in parsing JSON for CRS_ID : '
                                             || crs_rec.crs_id
                                             || '. '
                                             || sqlerrm
                                             || dbms_utility.format_error_backtrace());

                    rollback;
                    v_crs_master_id := 0;
            end;

        end loop;

        if v_crs_master_id != 0 then
            select
                json_object(
                    'HALO_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 200,
                    'HALO_MESSAGE' value 'CRS record created.'
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        elsif
            v_crs_master_id = 0
            and check_mq = 1
        then
            select
                json_object(
                    'HALO_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 500,
                    'HALO_MESSAGE' value l_status
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        else
            select
                json_object(
                    'HALO_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 500,
                    'HALO_MESSAGE' value 'CRS records not created.'
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        end if;

    exception
        when configuration_ex then
            select
                json_object(
                    'HALO_EXISTING_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 400,
                    'HALO_MESSAGE' value 'Configuration missing. Please contact Administrator.'
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        when input_validation_ex then
            halo_db_logger.write_log('CRS', 'HALO', 'SIGNAL MANAGEMENT', 'GOM_CRS_DATA_INSERT_CALL', 4,
                                     l_status);
            select
                json_object(
                    'HALO_EXISTING_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 401,
                    'HALO_MESSAGE' value l_status
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        when rule_violation_ex then
            select
                json_object(
                    'HALO_EXISTING_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 500,
                    'HALO_MESSAGE' value 'MQ MASTER ID IS NOT PRESENT'
                )
            into v_json_response
            from
                dual;

            return v_json_response;
        when others then
            halo_db_logger.write_log('CRS',
                                     'HALO',
                                     'SIGNAL MANAGEMENT',
                                     'GOM_CRS_DATA_INSERT_CALL',
                                     4,
                                     'Unknown Error Occurred in GOM_CRS_DATA_INSERT_CALL : '
                                     || sqlerrm
                                     || dbms_utility.format_error_backtrace());

            select
                json_object(
                    'HALO_EXISTING_CODE' value v_crs_master_id,
                    'Revision' value v_crs_revision,
                    'HTTP_STATUS_CODE' value 402,
                    'HALO_MESSAGE' value 'Unhandled exception. Please contact Administrator.'
                )
            into v_json_response
            from
                dual;
           -- ROLLBACK;
            return v_json_response;
    end gom_crs_data_insert_call;

end signal_management_inbound_apis;
/

