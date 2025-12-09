-- liquibase formatted sql
-- changeset HALO:1764243454929 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_clone_process_record.sql
-- sqlcl_snapshot src/database/halo/functions/gom_clone_process_record.sql:null:228639f3b2019b164dc94f529c3ab93dd1189c44:create

create or replace function halo.gom_clone_process_record (
    p_process_record_id in number,
    p_include_contents  number default 1
) return number is
   /*------------------------------------------------
   -- Purpose:            Clones the process record including child records
   -- Input/Output:       p_process_record_id: ID of the process record to clone. Returns the process id of the clone
   --                     p_include_contents: Set to 1 to skip cloning of MASTER_CONTENTS
   -- Changes:            1.0, 2018-08-25 Created (PSP)
   --                     2.0, 2019-11-11 (PSP) Updated due to HALO 2.1
   --                     3.0, 2020-02-19 (PSP) Updated due to HALO 2.2 (Added support for CHILD_SEQUENCE_NO on cross- and child tables)
   --                     4.0, 2020-03-24 (PSP) HALO 2.2: E2B R3 tables added. GOM_ORGENTITY_X_TERRITORY replaced with GOM_PROCESS_MASTER_X_TERRITORY. orgentities_x_orgentities replaced with gom_orgentity_x_orgentity cross table
   --                                           Workflow initiation logic added to start workflow imediately after cloning.
   --                     5.0, 2020-07-31 (PSP): Added E2B R3 fields for sender- and receiver ID (C.3 tags)
   --                     6.0, 2020-08-11 (PSP): Added additional fields for Combination products (HALO 2.2.6) - not yet in use
   --                     7.0, 2021-03-10 (PSP): Added R2 receiver fields. CSSERVICE-136550
   --                     8.0, 2021-10-24 (PSP): JIRA HAL-156 added ORGENTITIES_PRODUCT_DESCRIPTION, JIRA HAL-99 added MASTER_CONTENTS and table GOM_NOTIFICATIONS. Added p_include_contents
   --                     8.1, 2021-11-03 (DAL): HAL-185: Clone ICSR.  Moved ICSR Clone logic into ICSR_MANAGEMENT.
   --                     8.2, 2021-11-03 (DAL): HAL-187: Clone MP.
   --                     8.3, 2021-11-03 (DAL): HAL-186: Clone MIR/FSCA.
   --                     8.4, 2021-11-16 (PSP): Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233
   --                     8.5, 2022-01-11 (PSP): Updated to add GMDN- and MedDRA collection tables, Added master link table
   --                     8.6, 2022-02-22 (PSP): Added call to MIR_MANAGEMENT.CLONE_MIR
   --                     8.7, 2022-04-12 (PSP): Removed audit calls (this will be handled by backend job (existing feature) for better performance)
   --                     8.8, 2022-07-08 (PSP): Added gom_agreements https://insife.atlassian.net/browse/HLP-1534
   --                     8.9, 2022-07-24 (PSP): Removed HALO_CODE from the scope of the gom_Agreement cloning (virtual column)
   --                     8.10, 2022-07-27 (PSP): Added AGREEMENT_STATUS_BUSINESS_REL and AGREEMENT_STOP_DATE_ACTUAL (https://insife.atlassian.net/browse/HLP-1534)
   --                     8.11, 2022-07-31 (psp): Added GOM_EVENT_LISTEDNESS https://insife.atlassian.net/browse/HLP-1349
   --                     9.0, 2022-09-10 (psp): Added cloning of access + "Copy of " prefix on clone https://insife.atlassian.net/browse/HLP-2379
   --                    10.0, 2022-11-01 (JD): Added column ORGENTITIES_STATE to GOM_ORGENTITIES - JIRA-HLP-2485
   --                    10.1, 2022-11-06 (PSP): Placeholder for https://insife.atlassian.net/browse/HLP-2739 (for later implementation)
   --                    11.0, 2023-02-13 PSP: Added Address and contact info fields for GOM_AGREEMENTS https://insife.atlassian.net/browse/HLP-2739
   --                    11.1, 2023-02-15 PSP: Added TERM_LEVEL_X_COLLECTION https://insife.atlassian.net/browse/HLP-3700
   --                    11.2, 2023-02-15 AJ: Added TREND_BATCH https://insife.atlassian.net/browse/HLP-3489
   --                    11.3, 2023-04-11 JD: Added column OUTB_FILE_PREFIX_ID to GOM_ORGENTITIES - JIRA-HLP-4440
   --                    12, 2024-02-16 GK: Added LINKED_REVISION column in the first insert to GOM_PROCESS_MASTER_LINKED_RECORDS and added second insert referencing LINKED_MASTER_ID column (HLP-7583)
   --                    13, 2024-03-11 JD: HLP-7093: New table GOM_PROCESS_MASTER_X_ASSIGNEE
   --                    14, 2024-03-20 PSP: HLP-8233 Added  "PATH", "CATEGORY", "SCOPE", "WEIGHT", "MQ", "MEDDRA_VERSION", "LANGUAGE_CODE" to term_level_x_collection table copy. Added "ORIG_xx" columns to MEDDRA_X_COLLECTION
   --                    15, 2024-06-07  JD: HLP-8962: Added column IS_PRIMARY to table GOM_PROCESS_MASTER_X_TERRITORY.columns
   --                    16.0 2024-06-21 GK: HLP-8867: Added GOM_MASTER_ACTION table to cloning
   --                    16.1 2024-08-02 DH: HLP-9098: Added GOM_PROCESS_MASTER_X_STUDY_REG table to cloning
   --                    16.2 2024-09-24 AJ: HLP-9993: Added CRS tables GOM_LINKED_PRODUCTS, GOM_THERAPY and GOM_SAFETY_TOPIC to cloning
   --                    16.3 2024-10-14 AJ: HLP-10631: Added "RECEIVED_FROM_EMAIL" for GOM_PROCESS_MASTER table
   --                    16.4 2024-12-03 DH: HLP-6520: Added GOM_GOALS_PERFORMANCE
   --                    17.0 2025-02-04 AJ: HLP-10879: Added new columns CHILD_NUM_31 and CHILD_CHAR4000_11 in GOM_PROCESS_CHILD
   --                    18.0 2025-03-21 DL: HLP-12846: Added cloning of Product Term Collections
   --                    18.0 2025-04-30  DH:  HLP-13176 Added missing columns for MEDDRA_X_COLLECTION
   ------------------------------------------------*/
    v_new_master_id       number;
    v_new_master_wf_id    number;
    v_current_revision    number;
    v_wf_task_instance_id number;
    v_wf_task_id          number;
    v_clone_icsr_pk       number;
    v_clone_mp_pk         number;
    v_clone_md_pk         number;
    v_clone_mir_pk        number;
    v_clone_mp_licence_pk number;
    v_sci_ing_group_pk    number;
    v_product_group_pk    number;
    v_substance_group_pk  number;
---------------------------------------------
begin
   -- Get new master_id
    begin
        select
            gom_process_master_seq.nextval
        into v_new_master_id
        from
            dual;

    end;

   -- Get revision of the record to be cloned
    begin
        select
            revision
        into v_current_revision
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = p_process_record_id;

    exception
        when no_data_found then
         -- No current process record exists
            v_current_revision := 0;
    end;

    if v_new_master_id > 0 then
        insert into gom_process_master (
            current_revision,
            master_coreprocess,
            master_createtime,
            master_description,
            master_duedate,
            master_id,
            master_lastchanged,
            master_notes,
            master_orgentity_dest_id,
            master_orgentity_id,
            master_parent_id,
            master_product_id,
            master_study_id,
            master_title,
            master_type,
            master_user_id,
            master_wf_id,
            revision,
            master_url,
            master_snippets,
            master_approved_revision,
            master_deactivated,
            master_contents,
            received_from_email
        )
            select
                1,
                master_coreprocess,
                current_timestamp,
                master_description,
                null,
                v_new_master_id,
                current_timestamp,
                master_notes,
                master_orgentity_dest_id,
                master_orgentity_id,
                master_parent_id,
                master_product_id,
                master_study_id,
                substr('Copy of ' || master_title, 1, 250),
                master_type,
                master_user_id,
                master_wf_id,
                1,
                master_url,
                master_snippets,
                0,
                0,
                case
                    when p_include_contents = 0 then
                        null
                    else
                        master_contents
                end,
                received_from_email
            from
                gom_process_master
            where
                    current_revision = 1
                and revision = v_current_revision
                and master_id = p_process_record_id;

      -- Handle child records
        insert into gom_process_child (
            child_sequence_no,
            page_id,
            child_current_revision,
            child_revision,
            child_id,
            child_unique_id,
            child_char255_16,
            child_char255_17,
            child_char255_18,
            child_char255_19,
            child_char255_20,
            child_char255_21,
            child_char255_22,
            child_char255_23,
            child_char255_24,
            child_char255_25,
            child_char255_26,
            child_char255_27,
            child_char255_28,
            child_char255_29,
            child_char255_30,
            child_char255_31,
            child_char255_32,
            child_char255_33,
            child_char255_34,
            child_char255_35,
            child_char255_36,
            child_char255_37,
            child_char255_38,
            child_char255_39,
            child_char255_40,
            child_char255_1,
            child_char255_10,
            child_char255_11,
            child_char255_12,
            child_char255_13,
            child_char255_14,
            child_char255_15,
            child_char255_2,
            child_char255_3,
            child_char255_4,
            child_char255_5,
            child_char255_6,
            child_char255_7,
            child_char255_8,
            child_char255_9,
            child_char4000_1,
            child_char4000_10,
            child_char4000_11,
            child_char4000_2,
            child_char4000_3,
            child_char4000_4,
            child_char4000_5,
            child_char4000_6,
            child_char4000_7,
            child_char4000_8,
            child_char4000_9,
            child_clob,
            child_clob_1,
            child_clob_2,
            child_date_1,
            child_date_10,
            child_date_2,
            child_date_3,
            child_date_4,
            child_date_5,
            child_date_6,
            child_date_7,
            child_date_8,
            child_date_9,
            child_num_1,
            child_num_10,
            child_num_11,
            child_num_12,
            child_num_13,
            child_num_14,
            child_num_15,
            child_num_16,
            child_num_17,
            child_num_18,
            child_num_19,
            child_num_2,
            child_num_20,
            child_num_21,
            child_num_22,
            child_num_23,
            child_num_24,
            child_num_25,
            child_num_26,
            child_num_27,
            child_num_28,
            child_num_29,
            child_num_3,
            child_num_30,
            child_num_31,
            child_num_4,
            child_num_5,
            child_num_6,
            child_num_7,
            child_num_8,
            child_num_9,
            child_timestamp_1,
            child_timestamp_2,
            child_timestamp_3,
            child_timestamp_4
        )
            select
                child_sequence_no,
                page_id,
                1,
                1,
                v_new_master_id,
                gom_process_child_unique_id_seq.nextval,
                child_char255_16,
                child_char255_17,
                child_char255_18,
                child_char255_19,
                child_char255_20,
                child_char255_21,
                child_char255_22,
                child_char255_23,
                child_char255_24,
                child_char255_25,
                child_char255_26,
                child_char255_27,
                child_char255_28,
                child_char255_29,
                child_char255_30,
                child_char255_31,
                child_char255_32,
                child_char255_33,
                child_char255_34,
                child_char255_35,
                child_char255_36,
                child_char255_37,
                child_char255_38,
                child_char255_39,
                child_char255_40,
                child_char255_1,
                child_char255_10,
                child_char255_11,
                child_char255_12,
                child_char255_13,
                child_char255_14,
                child_char255_15,
                child_char255_2,
                child_char255_3,
                child_char255_4,
                child_char255_5,
                child_char255_6,
                child_char255_7,
                child_char255_8,
                child_char255_9,
                child_char4000_1,
                child_char4000_10,
                child_char4000_11,
                child_char4000_2,
                child_char4000_3,
                child_char4000_4,
                child_char4000_5,
                child_char4000_6,
                child_char4000_7,
                child_char4000_8,
                child_char4000_9,
                child_clob,
                child_clob_1,
                child_clob_2,
                child_date_1,
                child_date_10,
                child_date_2,
                child_date_3,
                child_date_4,
                child_date_5,
                child_date_6,
                child_date_7,
                child_date_8,
                child_date_9,
                child_num_1,
                child_num_10,
                child_num_11,
                child_num_12,
                child_num_13,
                child_num_14,
                child_num_15,
                child_num_16,
                child_num_17,
                child_num_18,
                child_num_19,
                child_num_2,
                child_num_20,
                child_num_21,
                child_num_22,
                child_num_23,
                child_num_24,
                child_num_25,
                child_num_26,
                child_num_27,
                child_num_28,
                child_num_29,
                child_num_3,
                child_num_30,
                child_num_31,
                child_num_4,
                child_num_5,
                child_num_6,
                child_num_7,
                child_num_8,
                child_num_9,
                child_timestamp_1,
                child_timestamp_2,
                child_timestamp_3,
                child_timestamp_4
            from
                gom_process_child
            where
                    child_revision = v_current_revision
                and child_id = p_process_record_id;

         -- Handle child list records 
        insert into gom_process_child_list (
            master_id,
            master_revision,
            page_id,
            child_num_1,
            child_num_2,
            child_char255_1,
            child_char255_2,
            child_char255_3,
            child_char255_4,
            child_char4000_1,
            child_char4000_2,
            child_date_1,
            child_date_2,
            child_timestamp_1,
            child_timestamp_2
        )
            select
                v_new_master_id,
                1,
                page_id,
                child_num_1,
                child_num_2,
                child_char255_1,
                child_char255_2,
                child_char255_3,
                child_char255_4,
                child_char4000_1,
                child_char4000_2,
                child_date_1,
                child_date_2,
                child_timestamp_1,
                child_timestamp_2
            from
                gom_process_child_list
            where
                    master_id = p_process_record_id
                and master_revision = v_current_revision;

         -- E2B R3 child forms   DL: HAL-185: Clone ICSR - Moved to ICSR_MANAGEMENT package
         -- Clone the MIR as a New Master ID, Revision 1
        begin
            v_clone_mir_pk := mir_management.clone_mir(
                p_master_id     => p_process_record_id,
                p_revision      => v_current_revision,
                p_new_master_id => v_new_master_id,
                p_new_revision  => 1
            );
        exception
            when no_data_found then
                null;
        end;

      -- Clone Product Devices
        begin
            if mpd_lookups.get_mp_id(p_process_record_id, v_current_revision) is not null then
                v_clone_md_pk := product_management.clone_mp(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- Clone Products
        begin
            if mpd_lookups.get_device_id(p_process_record_id, v_current_revision) is not null then
                v_clone_mp_pk := product_management.clone_device(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- Clone Product Licences
        begin
            if mpd_lookups.get_license_id(p_process_record_id, v_current_revision) is not null then
                v_clone_mp_licence_pk := product_management.clone_license(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- Clone the ICSR as a New Master ID, Revision 1
        begin
            v_clone_icsr_pk := icsr_management.clone_icsr(
                p_master_id     => p_process_record_id,
                p_revision      => v_current_revision,
                p_new_master_id => v_new_master_id,
                p_new_revision  => 1
            );
        exception
            when no_data_found then
                null;
        end;

      -- Clone SCI_ING_GROUP
        begin
            if mpd_lookups.get_sci_ing_grp_id(p_process_record_id, v_current_revision) is not null then
                v_sci_ing_group_pk := product_management.clone_sci_ing_group(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- Clone Product Group
        begin
            if mpd_lookups.get_mpd_mp_group_id(p_process_record_id, v_current_revision) is not null then
                v_product_group_pk := product_management.clone_product_group(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- Clone Substance Group
        begin
            if mpd_lookups.get_substance_group_id(p_process_record_id, v_current_revision) is not null then
                v_substance_group_pk := product_management.clone_substance_group(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_master_id,
                    p_new_revision  => 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;

      -- CHILD TABLES
        insert into gom_orgentities (
            orgentities_product_families,
            orgentities_roles_description,
            current_revision,
            orgentities_address,
            orgentities_agreementdescr,
            orgentities_agreementid,
            orgentities_changedby,
            orgentities_city,
            orgentities_state,
            orgentities_country,
            orgentities_createtime,
            orgentities_id,
            orgentities_lastchanged,
            orgentities_name,
            orgentities_postal,
            orgentities_rep_destination,
            orgentities_type,
            revision,
            orgentities_phone,
            orgentities_24h,
            orgentities_fax,
            orgentities_email,
            orgentities_email_clin,
            orgentities_email_other,
            orgentities_eu_obligations,
            orgentities_other_contacts,
            orgentities_url,
            orgentities_blinded_identifier,
            orgentities_benchmark_grouping,
            orgentities_contract_no,
            orgentities_agreement_owner,
            orgentities_agreement_owner_ty,
            agreement_start_date,
            agreement_stop_date,
            agreement_stop_date_actual,
            master_agreement_start_date,
            master_agreement_late_reason,
            orgentities_no_agreement,
            agreement_template_version,
            agreement_version,
            agreement_location,
            agreement_contract_owner,
            e2b_city,
            e2b_countrycode,
            e2b_department,
            e2b_emailaddress,
            e2b_familyname,
            e2b_fax,
            e2b_faxcountrycode,
            e2b_faxextension,
            e2b_givenname,
            e2b_identifier,
            e2b_middlename,
            e2b_organization,
            e2b_postcode,
            e2b_state,
            e2b_streetaddress,
            e2b_tel,
            e2b_telcountrycode,
            e2b_telextension,
            e2b_title,
            e2b_type,
            orgentities_product_description,
            outb_file_prefix_id
        )
            select
                orgentities_product_families,
                orgentities_roles_description,
                1,
                orgentities_address,
                orgentities_agreementdescr,
                orgentities_agreementid,
                orgentities_changedby,
                orgentities_city,
                orgentities_state,
                orgentities_country,
                current_timestamp,
                v_new_master_id,
                orgentities_lastchanged,
                orgentities_name,
                orgentities_postal,
                orgentities_rep_destination,
                orgentities_type,
                1,
                orgentities_phone,
                orgentities_24h,
                orgentities_fax,
                orgentities_email,
                orgentities_email_clin,
                orgentities_email_other,
                orgentities_eu_obligations,
                orgentities_other_contacts,
                orgentities_url,
                orgentities_blinded_identifier,
                orgentities_benchmark_grouping,
                orgentities_contract_no,
                orgentities_agreement_owner,
                orgentities_agreement_owner_ty,
                agreement_start_date,
                agreement_stop_date,
                agreement_stop_date_actual,
                master_agreement_start_date,
                master_agreement_late_reason,
                orgentities_no_agreement,
                agreement_template_version,
                agreement_version,
                agreement_location,
                agreement_contract_owner,
                e2b_city,
                e2b_countrycode,
                e2b_department,
                e2b_emailaddress,
                e2b_familyname,
                e2b_fax,
                e2b_faxcountrycode,
                e2b_faxextension,
                e2b_givenname,
                e2b_identifier,
                e2b_middlename,
                e2b_organization,
                e2b_postcode,
                e2b_state,
                e2b_streetaddress,
                e2b_tel,
                e2b_telcountrycode,
                e2b_telextension,
                e2b_title,
                e2b_type,
                orgentities_product_description,
                outb_file_prefix_id
            from
                gom_orgentities
            where
                    revision = v_current_revision
                and orgentities_id = p_process_record_id;

      -- Generic x-tables for product, study, territory and orgentity
        insert into gom_process_crossref (
            master_id,
            master_revision,
            study_list,
            product_list,
            orgentity_list,
            territory_list,
            custom_1,
            custom_2,
            custom_3,
            custom_4,
            custom_5,
            page_id,
            crossref_id,
            child_sequence_no
        )
            select
                v_new_master_id,
                1,
                study_list,
                product_list,
                orgentity_list,
                territory_list,
                custom_1,
                custom_2,
                custom_3,
                custom_4,
                custom_5,
                page_id,
                gom_process_crossref_seq.nextval,
                child_sequence_no
            from
                gom_process_crossref
            where
                    master_revision = v_current_revision
                and master_id = p_process_record_id;

      -- X-TABLES
        insert into gom_capa_x_group (
            capa_revision,
            cxg_capaid,
            cxg_groupid
        )
            select
                1,
                v_new_master_id,
                cxg_groupid
            from
                gom_capa_x_group
            where
                    capa_revision = v_current_revision
                and cxg_capaid = p_process_record_id;

        insert into gom_capa_x_task (
            capa_revision,
            cxt_capaid,
            cxt_taskid
        )
            select
                1,
                v_new_master_id,
                cxt_taskid
            from
                gom_capa_x_task
            where
                    capa_revision = v_current_revision
                and cxt_capaid = p_process_record_id;

        insert into gom_process_master_x_product (
            gxp_revision,
            gxp_master_id,
            gxp_product_id,
            mah,
            databaseholder,
            joint_escalation,
            ccsi_in_place,
            countries
        )
            select
                1,
                v_new_master_id,
                gxp_product_id,
                mah,
                databaseholder,
                joint_escalation,
                ccsi_in_place,
                countries
            from
                gom_process_master_x_product
            where
                    gxp_revision = v_current_revision
                and gxp_master_id = p_process_record_id;

        insert into gom_orgentity_x_study (
            org_revision,
            oxs_orgentityid,
            oxs_studyid
        )
            select
                1,
                v_new_master_id,
                oxs_studyid
            from
                gom_orgentity_x_study
            where
                    org_revision = v_current_revision
                and oxs_orgentityid = p_process_record_id;

        insert into gom_process_master_x_study_reg (
            master_id,
            revision,
            study_registration_type,
            study_registration_number,
            study_registration_country,
            create_time,
            last_modified_date,
            reg_num_1,
            reg_num_2,
            reg_num_3,
            reg_char255_1,
            reg_char255_2,
            reg_char255_3,
            reg_date_1
        )
            select
                v_new_master_id,
                1,
                study_registration_type,
                study_registration_number,
                study_registration_country,
                create_time,
                last_modified_date,
                reg_num_1,
                reg_num_2,
                reg_num_3,
                reg_char255_1,
                reg_char255_2,
                reg_char255_3,
                reg_date_1
            from
                gom_process_master_x_study_reg
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

      -- Clone Access config. (org. entities only)
        insert into gom_orgentity_x_orgentity (
            oxo_orgentity_revision,
            oxo_orgentity_id,
            oxo_orgentity_linked_id
        )
            select
                oxo_orgentity_revision,
                oxo_orgentity_id,
                v_new_master_id
            from
                gom_orgentity_x_orgentity
            where
                    oxo_orgentity_linked_id = p_process_record_id
                and oxo_orgentity_revision = gom_current_prec_revision(oxo_orgentity_id);          -- Add link in the "owner" record latest revision only
        insert into gom_process_master_x_territory (
            gxt_revision,
            gxt_master_id,
            gxt_territory_id,
            is_primary
        )
            select
                1,
                v_new_master_id,
                gxt_territory_id,
                is_primary
            from
                gom_process_master_x_territory
            where
                    gxt_revision = v_current_revision
                and gxt_master_id = p_process_record_id;

        insert into gom_orgentity_x_orgentity (
            oxo_orgentity_revision,
            oxo_orgentity_id,
            oxo_orgentity_linked_id
        )
            select
                1,
                v_new_master_id,
                oxo_orgentity_linked_id
            from
                gom_orgentity_x_orgentity
            where
                    oxo_orgentity_revision = v_current_revision
                and oxo_orgentity_id = p_process_record_id;

        insert into gom_process_master_x_assignee (
            gxa_revision,
            gxa_master_id,
            gxa_master_user_id,
            assignment_type_id
        )
            select
                1,
                v_new_master_id,
                gxa_master_user_id,
                assignment_type_id
            from
                gom_process_master_x_assignee
            where
                    gxa_revision = v_current_revision
                and gxa_master_id = p_process_record_id
                and nvl(assignment_type_id, -1) <> 1;

        insert into gom_rmd_x_risk (
            risk_revision,
            rmd_revision,
            rxr_riskid,
            rxr_rmdid
        )
            select
                1,
                rmd_revision,
                v_new_master_id,
                rxr_rmdid
            from
                gom_rmd_x_risk
            where
                    risk_revision = v_current_revision
                and rxr_riskid = p_process_record_id
                and gom_current_prec_revision(rxr_rmdid) = rmd_revision;

        insert into gom_rmd_x_risk (
            risk_revision,
            rmd_revision,
            rxr_riskid,
            rxr_rmdid
        )
            select
                risk_revision,
                1,
                rxr_riskid,
                v_new_master_id
            from
                gom_rmd_x_risk
            where
                    rmd_revision = 1
                and rxr_rmdid = p_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

        insert into gom_risk_x_rmm (
            risk_revision,
            rmm_revision,
            rxr_riskid,
            rxr_rmmid
        )
            select
                1,
                rmm_revision,
                v_new_master_id,
                rxr_rmmid
            from
                gom_risk_x_rmm
            where
                    risk_revision = v_current_revision
                and rxr_riskid = p_process_record_id
                and gom_current_prec_revision(rxr_rmmid) = rmm_revision;

        insert into gom_risk_x_rmm (
            risk_revision,
            rmm_revision,
            rxr_riskid,
            rxr_rmmid
        )
            select
                risk_revision,
                1,
                rxr_riskid,
                v_new_master_id
            from
                gom_risk_x_rmm
            where
                    rmm_revision = v_current_revision
                and rxr_rmmid = p_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

        insert into gom_rmd_x_rmm (
            rmd_revision,
            rmm_revision,
            rxr_rmdid,
            rxr_rmmid
        )
            select
                1,
                rmm_revision,
                v_new_master_id,
                rxr_rmmid
            from
                gom_rmd_x_rmm
            where
                    rmd_revision = 1
                and rxr_rmdid = p_process_record_id
                and gom_current_prec_revision(rxr_rmmid) = rmm_revision;

        insert into gom_rmd_x_rmm (
            rmd_revision,
            rmm_revision,
            rxr_rmdid,
            rxr_rmmid
        )
            select
                rmd_revision,
                1,
                rxr_rmdid,
                v_new_master_id
            from
                gom_rmd_x_rmm
            where
                    rmm_revision = 1
                and rxr_rmmid = p_process_record_id
                and gom_current_prec_revision(rxr_rmdid) = rmd_revision;

        insert into gom_rmd_x_territory (
            rmd_revision,
            rxt_rmdid,
            rxt_territoryid
        )
            select
                1,
                v_new_master_id,
                rxt_territoryid
            from
                gom_rmd_x_territory
            where
                    rmd_revision = v_current_revision
                and rxt_rmdid = p_process_record_id;

        insert into gom_rms_x_product (
            rms_revision,
            rxp_productdesc,
            rxp_productid,
            rxp_rmsid
        )
            select
                1,
                rxp_productdesc,
                rxp_productid,
                v_new_master_id
            from
                gom_rms_x_product
            where
                    rms_revision = v_current_revision
                and rxp_rmsid = p_process_record_id;

        insert into gom_rms_x_risk (
            risk_revision,
            rms_revision,
            rxr_riskid,
            rxr_rmsid
        )
            select
                1,
                rms_revision,
                v_new_master_id,
                rxr_rmsid
            from
                gom_rms_x_risk
            where
                    risk_revision = v_current_revision
                and rxr_riskid = p_process_record_id
                and gom_current_prec_revision(rxr_rmsid) = rms_revision;

        insert into gom_rms_x_risk (
            risk_revision,
            rms_revision,
            rxr_riskid,
            rxr_rmsid
        )
            select
                risk_revision,
                1,
                rxr_riskid,
                v_new_master_id
            from
                gom_rms_x_risk
            where
                    rms_revision = v_current_revision
                and rxr_rmsid = p_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

      -- Linked records
        insert into gom_process_master_linked_records (
            master_id,
            revision,
            linked_master_id,
            linked_revision,
            link_type_id,
            reason
        )
            select
                v_new_master_id,
                1,
                linked_master_id,
                linked_revision,
                link_type_id,
                reason
            from
                gom_process_master_linked_records
            where
                    revision = v_current_revision
                and master_id = p_process_record_id;

        insert into gom_process_master_linked_records (
            master_id,
            revision,
            linked_master_id,
            linked_revision,
            link_type_id,
            reason
        )
            select
                master_id,
                revision,
                v_new_master_id,
                1,
                link_type_id,
                reason
            from
                gom_process_master_linked_records
            where
                    linked_revision = v_current_revision
                and linked_master_id = p_process_record_id;

      -- MedDRA and GMDN collections
        insert into term_level_x_collection (
            collection_id,
            collection_revision,
            term_name,
            code,
            term_level,
            selection_type,
            path,
            category,
            scope,
            weight,
            mq,
            meddra_version,
            language_code
        )
            select
                v_new_master_id,
                1,
                term_name,
                code,
                term_level,
                selection_type,
                path,
                category,
                scope,
                weight,
                mq,
                meddra_version,
                language_code
            from
                term_level_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = p_process_record_id;

        insert into gmdn_collection_x_collection (
            collection_id,
            collection_revision,
            gmdn_collection
        )
            select
                v_new_master_id,
                1,
                gmdn_collection
            from
                gmdn_collection_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = p_process_record_id;

        insert into gmdn_x_collection (
            collection_id,
            collection_revision,
            gmdn_code
        )
            select
                v_new_master_id,
                1,
                gmdn_code
            from
                gmdn_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = p_process_record_id;

        insert into meddra_x_collection (
            collection_id,
            meddra_soc_code,
            meddra_hlgt_code,
            meddra_hlt_code,
            meddra_pt_code,
            meddra_llt_code,
            collection_revision,
            meddra_soc_name,
            meddra_hlgt_name,
            meddra_hlt_name,
            meddra_pt_name,
            meddra_llt_name,
            selection_type, --HLP-13176
            indiv_scope, --HLP-13176
            orig_from_lvl,--HLP-13176
            orig_from_code,--HLP-13176
            orig_from_category,--HLP-13176
            orig_from_weight,--HLP-13176
            language_code,--HLP-13176
            meddra_version
        )--HLP-13176
            select
                v_new_master_id,
                meddra_soc_code,
                meddra_hlgt_code,
                meddra_hlt_code,
                meddra_pt_code,
                meddra_llt_code,
                1,
                meddra_soc_name,
                meddra_hlgt_name,
                meddra_hlt_name,
                meddra_pt_name,
                meddra_llt_name,
                selection_type, --HLP-13176
                indiv_scope, --HLP-13176
                orig_from_lvl,--HLP-13176
                orig_from_code,--HLP-13176
                orig_from_category,--HLP-13176
                orig_from_weight,--HLP-13176
                language_code,--HLP-13176
                meddra_version
            from
                meddra_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = p_process_record_id;

      -- HLP-12846: Clone Product Collections
        whodd_load.clone_collection_content(
            p_old_master_id => p_process_record_id,
            p_new_master_id => v_new_master_id,
            p_old_revision  => v_current_revision,
            p_new_revision  => 1
        );

        insert into gom_notifications (
            notif_id,
            master_id,
            master_revision,
            recipient,
            sent_timestamp,
            group_id
        )
            select
                gom_notifications_seq.nextval,
                v_new_master_id,
                1,
                recipient,
                null,
                group_id
            from
                gom_notifications
            where
                    master_id = p_process_record_id
                and master_revision = v_current_revision;

        insert into gom_agreements (
            master_id,
            revision,
            agreement_status_business_rel,
            agreement_type,
            agreement_id,
            agreement_descr,
            agreement_name,
            current_revision,
            agreement_phone,
            agreement_24h,
            agreement_fax,
            agreement_email,
            agreement_eu_obligations,
            agreement_other_contacts,
            agreement_url,
            agreement_blinded_identifier,
            agreement_email_clin,
            agreement_email_other,
            agreement_contract_no,
            agreement_roles_description,
            agreement_product_families,
            agreement_owner,
            agreement_owner_type,
            agreement_start_date,
            agreement_stop_date,
            master_agreement_start_date,
            master_agreement_late_reason,
            agreement_version,
            agreement_appendix_update,
            agreement_template,
            agreement_template_version,
            agreement_no_agreement,
            agreement_location,
            agreement_no_agreement_desc,
            agreement_contract_owner,
            sender_local_code,
            agreement_product_description,
            agreement_address,
            agreement_contact_info
        )
            select
                v_new_master_id,
                1,
                agreement_status_business_rel,
                agreement_type,
                agreement_id,
                agreement_descr,
                agreement_name,
                current_revision,
                agreement_phone,
                agreement_24h,
                agreement_fax,
                agreement_email,
                agreement_eu_obligations,
                agreement_other_contacts,
                agreement_url,
                agreement_blinded_identifier,
                agreement_email_clin,
                agreement_email_other,
                agreement_contract_no,
                agreement_roles_description,
                agreement_product_families,
                agreement_owner,
                agreement_owner_type,
                agreement_start_date,
                agreement_stop_date,
                master_agreement_start_date,
                master_agreement_late_reason,
                agreement_version,
                agreement_appendix_update,
                agreement_template,
                agreement_template_version,
                agreement_no_agreement,
                agreement_location,
                agreement_no_agreement_desc,
                agreement_contract_owner,
                sender_local_code,
                agreement_product_description,
                agreement_address,
                agreement_contact_info
            from
                gom_agreements
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

        insert into trend_batch (
            master_id,
            revision,
            report_date,
            org_name,
            contact_first_name,
            contact_last_name,
            contact_email,
            report_type,
            adverse_event_from_date,
            adverse_event_to_date,
            adverse_event_from_date_format,
            adverse_event_to_date_format,
            nca_report_num,
            mfr_ref_num,
            nomenclature_code,
            model_num,
            imdrf_code_choice1,
            imdrf_clinical_code_choice1,
            imdrf_health_code_choice1,
            last_modified_date,
            trend_based_upon_code,
            trend_based_upon_other,
            trend_info,
            trend_est_trigger_level,
            trend_identified_date
        )
            select
                v_new_master_id,
                1,
                report_date,
                org_name,
                contact_first_name,
                contact_last_name,
                contact_email,
                report_type,
                adverse_event_from_date,
                adverse_event_to_date,
                adverse_event_from_date_format,
                adverse_event_to_date_format,
                nca_report_num,
                mfr_ref_num,
                nomenclature_code,
                model_num,
                imdrf_code_choice1,
                imdrf_clinical_code_choice1,
                imdrf_health_code_choice1,
                last_modified_date,
                trend_based_upon_code,
                trend_based_upon_other,
                trend_info,
                trend_est_trigger_level,
                trend_identified_date
            from
                trend_batch
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

      -- Master Actions table
        insert into gom_master_action (
            master_id,
            item_group_id,
            action_type_id,
            item_responsible_user_id,
            action_status_id,
            action_description,
            item_open_date,
            item_due_date,
            item_completion_date,
            last_modified_date,
            nullified_date
        )
            select
                v_new_master_id,
                item_group_id,
                action_type_id,
                item_responsible_user_id,
                action_status_id,
                action_description,
                item_open_date,
                item_due_date,
                item_completion_date,
                last_modified_date,
                nullified_date
            from
                gom_master_action
            where
                master_id = p_process_record_id;

      --CRS Tables
        insert into gom_linked_products (
            linked_product_id,
            linked_master_id,
            linked_revision,
            prod_code,
            indication_name,
            created_date,
            entity_id,
            last_modified_date
        )
            select
                halo.gom_linked_products_seq.nextval,
                v_new_master_id,
                1,
                prod_code,
                indication_name,
                created_date,
                entity_id,
                last_modified_date
            from
                gom_linked_products
            where
                    linked_master_id = p_process_record_id
                and linked_revision = v_current_revision;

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
            user_soc,
            adr_confirmed,
            crscomment,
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
            created_date,
            rk_jppi,
            rk_other1,
            rk_other2,
            domain_name,
            additional_instructions,
            entity_id,
            last_modified_date
        )
            select
                halo.gom_safety_topic_seq.nextval,
                v_new_master_id,
                1,
                safety_topic_name,
                incoming_version,
                gender,
                age_group,
                age_min,
                age_max,
                age_unit,
                user_soc,
                adr_confirmed,
                crscomment,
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
                created_date,
                rk_jppi,
                rk_other1,
                rk_other2,
                domain_name,
                additional_instructions,
                entity_id,
                last_modified_date
            from
                gom_safety_topic
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

        insert into gom_therapy (
            id,
            master_id,
            revision,
            compound_code,
            therapy_type,
            therapy_name,
            generic_name,
            created_date,
            entity_id,
            last_modified_date
        )
            select
                halo.gom_therapy_seq.nextval,
                v_new_master_id,
                1,
                compound_code,
                therapy_type,
                therapy_name,
                generic_name,
                created_date,
                entity_id,
                last_modified_date
            from
                gom_therapy
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

      -- HLP-6520
        insert into gom_goals_performance (
            id,
            master_id,
            revision,
            objectives_id,
            goal_id,
            goal_comments,
            perf_jan_notes,
            perf_feb_notes,
            perf_mar_notes,
            perf_apr_notes,
            perf_may_notes,
            perf_jun_notes,
            perf_jul_notes,
            perf_aug_notes,
            perf_sep_notes,
            perf_oct_notes,
            perf_nov_notes,
            perf_dec_notes,
            user_id,
            entity_id
        )
            select
                gom_goals_performance_seq.nextval,
                v_new_master_id,
                1,
                objectives_id,
                goal_id,
                goal_comments,
                perf_jan_notes,
                perf_feb_notes,
                perf_mar_notes,
                perf_apr_notes,
                perf_may_notes,
                perf_jun_notes,
                perf_jul_notes,
                perf_aug_notes,
                perf_sep_notes,
                perf_oct_notes,
                perf_nov_notes,
                perf_dec_notes,
                user_id,
                entity_id
            from
                gom_goals_performance
            where
                    master_id = p_process_record_id
                and revision = v_current_revision;

    end if;

    begin
        select
            master_wf_id
        into v_new_master_wf_id
        from
            gom_process_master
        where
                master_id = v_new_master_id
            and current_revision = 1;

    end;
    insert into gom_study (
        gom_study_id,
        master_id,
        revision,
        status,
        phase,
        start_date,
        end_planned_date,
        end_date,
        sponsor_name,
        territory_notes,
        objectives,
        keywords,
        focus,
        enrolment,
        protocol_num,
        protocol_title,
        project_id,
        trial_identifier,
        api,
        api_notes,
        drug_identifier,
        pass,
        pass_eu,
        paes,
        blinding_type,
        blinding_status,
        study_type_id,
        other_study_type,
        last_modified_date,
        entity_id
    )
        select
            halo.seq_gom_study_pk.nextval,
            v_new_master_id,
            1,
            status,
            phase,
            start_date,
            end_planned_date,
            end_date,
            sponsor_name,
            territory_notes,
            objectives,
            keywords,
            focus,
            enrolment,
            protocol_num,
            protocol_title,
            project_id,
            trial_identifier,
            api,
            api_notes,
            drug_identifier,
            pass,
            pass_eu,
            paes,
            blinding_type,
            blinding_status,
            study_type_id,
            other_study_type,
            last_modified_date,
            entity_id
        from
            gom_study
        where
                master_id = p_process_record_id
            and revision = v_current_revision;

   -- Start workflow
    if v_new_master_wf_id is not null then
      -- Get first task of the relevant workflow
        v_wf_task_id := gom_get_first_wf_task_id(v_new_master_wf_id);
        if v_wf_task_id is not null then
            sdb_wf_new_task_instance(
                workflow_id       => v_new_master_wf_id,
                task_id           => v_wf_task_id,
                processrecord_id  => v_new_master_id,
                prec_revision     => 1,
                notes             => null,
                origin_id         => null,
                v_instance_id_out => v_wf_task_instance_id
            );

        end if;

    end if;

    return v_new_master_id;
exception
    when others then
        halo_db_logger.write_log('Core',
                                 'HALO',
                                 null,
                                 'GOM_CLONE_PROCESS_RECORD',
                                 4,
                                 'ERROR: GOM_CLONE_PROCESS_RECORD for record id: '
                                 || v_new_master_id
                                 || ' '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());
end;
/

