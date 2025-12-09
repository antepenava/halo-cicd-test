-- liquibase formatted sql
-- changeset HALO:1764324607868 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_new_proc_rec_revision.sql
-- sqlcl_snapshot src/database/halo/functions/gom_new_proc_rec_revision.sql:null:baaccabb2af928c4c003cebd6b041eab65c327d9:create

create or replace function halo.gom_new_proc_rec_revision (
    p_process_record_id     in number,
    p_new_process_record_id in number default null,
    p_productandeventmode   in number default 0
) return number is  
/* ------------------------------------------------  
-- Purpose:            Creates a new revision of a process record including all childforms and x-tables (cross-references)  
-- Input/Output:       v_process_record_id: ID of the process record to create a new revision for  
--                     p_new_process_record_id: Optional - can be used to overwrite another record (new revision) 
-- Version:            3.0  
-- Changes:            1.0,   2018-02-03 Created (PSP)  
--                     2.0,   2019-06-30 (PSP) Added gom_signals and updated risk related X table updates to ensure that only latest revisions are cloned.   
--                     3.0,   2019-07-30 (PSP) ORGENTITIES_X_ORGENTITIES added. GOM_PROCESS_CHILD ADDED. Obsolete child forms removed. GOM_MASTER_CROSSREF added.  
--                     4.0,   2020-02-19 (PSP) Updated due to HALO 2.2 - added CHILD_SEQUENCE_NO on cross-tables and child tables. E2B R3 child forms added  
--                                           gom_orgentity_x_territory replaced with gom_process_master_x_territory. ORGENTITIES_X_ORGENTITIES replaced with GOM_ORGENTITY_X_ORGENTITY crosstable  
--                                           Added support for revision_only column to avoid entries in the audit log when a new revision is made of cross tables  
--                                           Updated to return errors to the caller  
--                     5.0,   2020-07-31 (PSP) Added C_3 fields (Reporting destination fields)  
--                     6.0,   2020-08-11 (PSP) Added additional fields for Combination products (HALO 2.2.6) - not yet in use  
--                     7.0,   2020-09-06 (PSP) New fields added for HALO 2.3 
--                     8.0,   2021-02-05 (PSP) Added exclusion of child forms (based on page_id) which should not be copied to new revisions 
--                     9.0,   2021-02-20 (PSP): Added G_k_9_i_2_r_2_KR_1 and G_k_9_i_2_r_3_KR_1 
--                     10.0,  2021-03-12 (PSP): Added R2 receiver identifier fields (CSSERVICE-136550) 
--                     11.0,  2021-09-17 (Niraj Aggarwal): Added filter to avoid that PSMF details forms (Page ID 50) are cloned into new revisions. JIRA HAL-89 
--                     12.0,  2021-10-04 (PSP): Updated to support addition of a new revision into another record (i.e. to support ICSR follow-up FROM an intake workflow) JIRA HAL-104                             
--                     13.0,  2021-10-24 (PSP): JIRA HAL-156 added ORGENTITIES_PRODUCT_DESCRIPTION. JIRA HAL-99 added MASTER_CONTENTS and GOM_NOTIFICATIONS table. Removed product ID on GOM_E2BR3_G_K 
--                     13.1,  2021-11-03 (DAL): HAL-185: Clone ICSR.  Moved ICSR Clone logic into ICSR_MANAGEMENT. 
--                     13.2,  2021-11-03 (DAL): HAL-187: Clone MP. 
--                     13.3,  2021-11-03 (DAL): HAL-186: Clone MIR/FSCA.  
--                     13.4,  2021-11-16 (PSP): Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233 
--                     13.5,  2021-12-07 (PSP): Added master_priority  
--                     13.6,  2022-01-11 (PSP): Added MedDRA and GMDN cross tables, added Master link table 
--                     14.7,  2022-01-26 (psp): Added parameter p_productAndEventMode:  
                                0 = Clone the whole ICSR 
                                1 = Skip product/event tables for ICSRs (allows the caller to copy events/products separately) 
                                2 = ONLY clone product/event tables for ICSRs 
--                     14.8,  2022-02-22 (PSP): Added call to MIR_MANAGEMENT.CLONE_MIR
--                     14.9,  2022-03-16 (PSP) add SOURCE_SYSTEM_REF 
--                     14.10, 2022-05-15 (PSP): Removed revision_only  
--                     14.11, 2022-05-31 (PSP): Added License cloning call
--                     14.12, 2022-07-08 (PSP): Added gom_agreements
--                     14.13, 2022-07-24 (PSP): Removed HALO_CODE FROM the scope of the gom_Agreement cloning (virtual column)  
--                     14.14, 2022-07-27 (PSP): Added AGREEMENT_STATUS_BUSINESS_REL AND AGREEMENT_STOP_DATE_ACTUAL (https://insife.atlassian.net/browse/HLP-1534)   
--                     14.15, 2022-07-31 (psp): Added GOM_EVENT_LISTEDNESS https://insife.atlassian.net/browse/HLP-1349
--                     14.16, 2022-08-24 (PSP): Added GOM_AGREEMENT_X_ORG https://insife.atlassian.net/browse/HLP-2148
--                     14.17, 2022-09-09 PSP: Updated to clone linked records FROM the new/target record, when this is different FROM the source record (https://insife.atlassian.net/browse/HLP-2104)
--                     14.18, 2022-09-13 PSP: HLP - 2041 upversioning for the table SDB_X_GOM_REGREQ is removed.
--                     14.19, 2022-11-01 (JD): Added column ORGENTITIES_STATE to GOM_ORGENTITIES - JIRA-HLP-2485
--                     15.20, 2022-06-11 (PSP): Placeholder for https://insife.atlassian.net/browse/HLP-2739 (for later implementation)
--                     16,    2022-11-11 (PSP): Ensure that current_revision flags are cleared in old versions https://insife.atlassian.net/browse/HLP-2798  
--                     17,    2022-11-14 (PSP): ADDED ORGENTITIES_AGREEMENT_RECONCILIATION https://insife.atlassian.net/browse/HLP-2805 
--                     18,    2022-11-27 (PSP): Added page 301 (extensive review form) to excluded pages for upversioning gom_process_child https://insife.atlassian.net/browse/HLP-2925 
--                     19,    2022-11-30 PSP, Added agreement stop date (actual) for gom_agreements https://insife.atlassian.net/browse/HLP-2992 
--                     20,    2023-01-16 (PSP): Added product attributes in gom_process_master_x_product (https://insife.atlassian.net/browse/HLP-3252) 
--                     20.1,  2023-02-15 PSP: Added TERM_LEVEL_X_COLLECTION https://insife.atlassian.net/browse/HLP-3700  
--                       20.2,  2023-02-15 AJ: Added TREND_BATCH https://insife.atlassian.net/browse/HLP-3489
--                     20.3,  2023-04-11 JD: Added column OUTB_FILE_PREFIX_ID to GOM_ORGENTITIES - JIRA-HLP-4440
--                     20.4,  2023-08-07 PSP: Updated to set current_revision when upversioning gom_agreements (HLP-2798) 
--                     20.5,  2023-09-25 VK: HLP-6452 Added CLONE_SCI_ING_GROUP, CLONE_SUBSTANCE_GROUP, CLONE_PRODUCT_GROUP 
--                     20.6,  2024-02-11 PSP: HLP-7705 - Updated to preserve E2B references in gom_attachment (NOT files / attachments)
--                       21,    2024-02-16 GK: Added LINKED_REVISION column in the first insert to GOM_PROCESS_MASTER_LINKED_RECORDS and added second insert referencing LINKED_MASTER_ID column (HLP-7583)
--                     22,    2024-02-22 PSP: HLP-8208, Updated  GOM_EVENT_LISTEDNESS to correctly update product_id and event_id based on seq_num values.
--                     23,    2024-02-29 AJ: HLP-8254, Updated  GOM_EVENT_LISTEDNESS to correctly update product_id and event_id based on seq_num values.
--                     24,    2024-03-11 JD: HLP-7093, New table GOM_PROCESS_MASTER_X_ASSIGNEE
--                     25,    2024-03-20 PSP: NVS-806 Added  PATH, CATEGORY, SCOPE, WEIGHT, MQ,   MEDDRA_VERSION,   LANGUAGE_CODE to term_level_x_collection table copy. Added ORIG_xx columns to MEDDRA_X_COLLECTION
--                     25.1,  2024-05-14 DAL: HLP-8897: Added missing CLONE_DEVICE.
--                     26,    2024-06-07  JD: HLP-8962: Added column IS_PRIMARY to table GOM_PROCESS_MASTER_X_TERRITORY.
--                     27,    2024-06-26 GK: CUST-732: Adding the new column FILE_SIZE in the GOM_ATTACHMENT table
--                     28,   2024-08-02  DH: HLP-9098 : Added GOM_PROCESS_MASTER_X_STUDY_REG table to cloning
--                     29.   2024-09-24  AJ: HLP-9993 : Added CRS tables GOM_LINKED_PRODUCTS, GOM_THERAPY and GOM_SAFETY_TOPIC to cloning
--                     30.   2024-10-14  AJ: HLP-10631 : Added "RECEIVED_FROM_EMAIL" for GOM_PROCESS_MASTER table
--                     31.   2024-12-03  DH: HLP-6520: Added GOM_GOALS_PERFORMANCE
--                     32.   2025-02-04  AJ: HLP-10879 Added new columns CHILD_NUM_31 and CHILD_CHAR4000_11 in GOM_PROCESS_CHILD
--                     33.   2025-03-04  DL: HLP-12692: Clone Product Collections.
--                     33.1  2025-03-21  DL: HLP-12846: Tweak cloning of Product Term Collections.
------------------------------------------------ */

    v_process_record_id     number := p_process_record_id;
    v_current_revision      number := gom_current_prec_revision(p_process_record_id);
    v_new_process_record_id number := nvl(p_new_process_record_id, p_process_record_id);
    v_new_current_revision  number := gom_current_prec_revision(v_new_process_record_id);
    v_clone_icsr_pk         number;
    v_clone_mp_pk           number;
    v_clone_cd_pk           number;
    v_clone_mir_pk          number;
    v_productandeventmode   number := p_productandeventmode;
    v_clone_mp_license_pk   number;
    v_product_group_pk      number;
    v_substance_group_pk    number;
    v_sci_ing_group_pk      number;
 
---------------------------------------------  
begin
   -- Get new revision ID  
    begin
        select
            revision
        into v_current_revision
        from
            gom_process_master
        where
                current_revision = 1
            and master_id = v_process_record_id;

    exception
        when no_data_found then  
         -- No current process record exists  
            v_current_revision := 0;
    end;

    if v_current_revision > 0 then  
      -- Mark duplicate current row with matching process_record_id, mark the new row as current and mark old row as non-current  
      -- MASTER RECORD  
        update gom_process_master
        set
            current_revision = 0
        where
                current_revision = 1
            and master_id = v_new_process_record_id; 
 
      -- Set switch to block auditing - we do not want to audit non-GOM_PROCESS_MASTER records for an up-versioning.
      -- No need to unset - this happens automatically on commit of the main record
        if v_new_process_record_id is not null then
            auditing.set_rev_only(p_master_id => v_new_process_record_id);
        end if;

        insert into gom_process_master (
            source_system_ref,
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
            master_priority,
            received_from_email
        )
            select
                source_system_ref,
                1,
                master_coreprocess,
                master_createtime,
                master_description,
                null,
                v_new_process_record_id,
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
                v_new_current_revision + 1,
                master_url,
                master_snippets,
                0,
                0,
                master_contents,
                master_priority,
                received_from_email
            from
                gom_process_master  
      -- Obs for follow-up on a different record, we want to preserve the original master record (to avoid flipping workflow and other key attributes of the target record) 
            where
                    revision = v_new_current_revision
                and master_id = v_new_process_record_id;   
 
      -- X-TABLES  
        insert into gom_capa_x_group (
            capa_revision,
            cxg_capaid,
            cxg_groupid
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                cxg_groupid
            from
                gom_capa_x_group
            where
                    capa_revision = v_current_revision
                and cxg_capaid = v_process_record_id;

        insert into gom_capa_x_task (
            capa_revision,
            cxt_capaid,
            cxt_taskid
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                cxt_taskid
            from
                gom_capa_x_task
            where
                    capa_revision = v_current_revision
                and cxt_capaid = v_process_record_id;

        insert into gom_rmd_x_risk (
            risk_revision,
            rmd_revision,
            rxr_riskid,
            rxr_rmdid
        )
            select
                v_new_current_revision + 1,
                rmd_revision,
                v_new_process_record_id,
                rxr_rmdid
            from
                gom_rmd_x_risk
            where
                    risk_revision = v_current_revision
                and rxr_riskid = v_process_record_id
                and gom_current_prec_revision(rxr_rmdid) = rmd_revision;

        insert into gom_rmd_x_risk (
            risk_revision,
            rmd_revision,
            rxr_riskid,
            rxr_rmdid
        )
            select
                risk_revision,
                v_new_current_revision + 1,
                v_new_process_record_id,
                rxr_rmdid
            from
                gom_rmd_x_risk
            where
                    rmd_revision = 1
                and rxr_rmdid = v_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

        insert into gom_risk_x_rmm (
            risk_revision,
            rmm_revision,
            rxr_riskid,
            rxr_rmmid
        )
            select
                v_new_current_revision + 1,
                rmm_revision,
                v_new_process_record_id,
                rxr_rmmid
            from
                gom_risk_x_rmm
            where
                    risk_revision = v_current_revision
                and rxr_riskid = v_process_record_id
                and gom_current_prec_revision(rxr_rmmid) = rmm_revision;

        insert into gom_risk_x_rmm (
            risk_revision,
            rmm_revision,
            rxr_riskid,
            rxr_rmmid
        )
            select
                risk_revision,
                v_new_current_revision + 1,
                v_new_process_record_id,
                rxr_rmmid
            from
                gom_risk_x_rmm
            where
                    rmm_revision = v_current_revision
                and rxr_rmmid = v_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

        insert into gom_rmd_x_rmm (
            rmd_revision,
            rmm_revision,
            rxr_rmdid,
            rxr_rmmid
        )
            select
                v_new_current_revision + 1,
                rmm_revision,
                v_new_process_record_id,
                rxr_rmmid
            from
                gom_rmd_x_rmm
            where
                    rmd_revision = 1
                and rxr_rmdid = v_process_record_id
                and gom_current_prec_revision(rxr_rmmid) = rmm_revision;

        insert into gom_rmd_x_rmm (
            rmd_revision,
            rmm_revision,
            rxr_rmdid,
            rxr_rmmid
        )
            select
                rmd_revision,
                v_new_current_revision + 1,
                v_new_process_record_id,
                rxr_rmmid
            from
                gom_rmd_x_rmm
            where
                    rmm_revision = 1
                and rxr_rmmid = v_process_record_id
                and gom_current_prec_revision(rxr_rmdid) = rmd_revision;

        insert into gom_rmd_x_territory (
            rmd_revision,
            rxt_rmdid,
            rxt_territoryid
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                rxt_territoryid
            from
                gom_rmd_x_territory
            where
                    rmd_revision = v_current_revision
                and rxt_rmdid = v_process_record_id;

        insert into gom_rms_x_product (
            rms_revision,
            rxp_productdesc,
            rxp_productid,
            rxp_rmsid
        )
            select
                v_new_current_revision + 1,
                rxp_productdesc,
                rxp_productid,
                v_new_process_record_id
            from
                gom_rms_x_product
            where
                    rms_revision = v_current_revision
                and rxp_rmsid = v_process_record_id;

        insert into gom_rms_x_risk (
            risk_revision,
            rms_revision,
            rxr_riskid,
            rxr_rmsid
        )
            select
                v_new_current_revision + 1,
                rms_revision,
                v_new_process_record_id,
                rxr_rmsid
            from
                gom_rms_x_risk
            where
                    risk_revision = v_current_revision
                and rxr_riskid = v_process_record_id
                and gom_current_prec_revision(rxr_rmsid) = rms_revision;

        insert into gom_rms_x_risk (
            risk_revision,
            rms_revision,
            rxr_riskid,
            rxr_rmsid
        )
            select
                risk_revision,
                v_new_current_revision + 1,
                v_new_process_record_id,
                rxr_rmsid
            from
                gom_rms_x_risk
            where
                    rms_revision = v_current_revision
                and rxr_rmsid = v_process_record_id
                and gom_current_prec_revision(rxr_riskid) = risk_revision;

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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                    master_id = v_process_record_id
                and revision = v_current_revision;

      -- Linked records OBS - SPECIAL LOGIC! When cloning FROM a different record, we do not want to use the references FROM the new / FU record - instead we take the linked records FROM the existing / initial record
        insert into gom_process_master_linked_records (
            master_id,
            revision,
            linked_master_id,
            linked_revision,
            link_type_id,
            reason
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                linked_master_id,
                linked_revision,
                link_type_id,
                reason
            from
                gom_process_master_linked_records
            where
                    revision = v_new_current_revision
                and master_id = v_new_process_record_id;  -- This is intended - see above! 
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
                v_new_process_record_id,
                v_new_current_revision + 1,
                link_type_id,
                reason
            from
                gom_process_master_linked_records
            where
                    linked_revision = v_new_current_revision
                and linked_master_id = v_new_process_record_id;
 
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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                and collection_id = v_process_record_id;    
 
      -- HLP-12692: Clone Product Collections
      -- HLP-12846: Updated because clone proc can be to new
        whodd_load.clone_collection_content(
            p_old_master_id => v_process_record_id,
            p_new_master_id => v_new_process_record_id,
            p_old_revision  => v_current_revision,
            p_new_revision  => v_new_current_revision + 1
        );

        insert into gmdn_collection_x_collection (
            collection_id,
            collection_revision,
            gmdn_collection
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                gmdn_collection
            from
                gmdn_collection_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = v_process_record_id;

        insert into gmdn_x_collection (
            collection_id,
            collection_revision,
            gmdn_code
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                gmdn_code
            from
                gmdn_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = v_process_record_id;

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
            indiv_scope,
            orig_from_lvl,
            orig_from_code,
            orig_from_category,
            orig_from_weight,
            meddra_version,
            language_code
        )
            select
                v_new_process_record_id,
                meddra_soc_code,
                meddra_hlgt_code,
                meddra_hlt_code,
                meddra_pt_code,
                meddra_llt_code,
                v_new_current_revision + 1,
                meddra_soc_name,
                meddra_hlgt_name,
                meddra_hlt_name,
                meddra_pt_name,
                meddra_llt_name,
                indiv_scope,
                orig_from_lvl,
                orig_from_code,
                orig_from_category,
                orig_from_weight,
                meddra_version,
                language_code
            from
                meddra_x_collection
            where
                    collection_revision = v_current_revision
                and collection_id = v_process_record_id;    
 
      -- Clone ICSR
        begin
            v_clone_icsr_pk := icsr_management.clone_icsr(
                p_master_id           => v_process_record_id,
                p_revision            => v_current_revision,
                p_new_master_id       => v_new_process_record_id,
                p_new_revision        => v_new_current_revision + 1,
                p_productandeventmode => v_productandeventmode
            );
        exception
            when no_data_found then
                null;
        end;
 
      --  Clone MIR
        begin
            v_clone_mir_pk := mir_management.clone_mir(
                p_master_id     => p_process_record_id,
                p_revision      => v_current_revision,
                p_new_master_id => v_new_process_record_id,
                p_new_revision  => v_new_current_revision + 1
            );
        exception
            when no_data_found then
                null;
        end;
 
      -- Clone Products 
        begin
            if mpd_lookups.get_mp_id(p_process_record_id, v_current_revision) is not null then
                v_clone_mp_pk := product_management.clone_mp(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;
 
      -- HLP-8897: Clone Device was missing
        begin
            if mpd_lookups.get_device_id(p_process_record_id, v_current_revision) is not null then
                v_clone_cd_pk := product_management.clone_device(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;
 
      -- Clone Product Licences
        begin
            if mpd_lookups.get_license_id(p_process_record_id, v_current_revision) is not null then
                v_clone_mp_license_pk := product_management.clone_license(
                    p_master_id     => p_process_record_id,
                    p_revision      => v_current_revision,
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
                );

            end if;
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
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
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
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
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
                    p_new_master_id => v_new_process_record_id,
                    p_new_revision  => v_new_current_revision + 1
                );

            end if;
        exception
            when no_data_found then
                null;
        end;
 
 
      -- Handle standard child forms (generic form table) 
        update gom_process_child
        set
            child_current_revision = 0
        where
                child_current_revision = 1
            and child_id = p_process_record_id; -- OBS: Use old record ID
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
                v_new_current_revision + 1,
                v_new_process_record_id,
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
                and child_id = v_process_record_id
                and page_id not in ( 2, 50, 301 ); 
 
        -- Handle standard child list (genric list table)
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
                master_id,
                master_revision + 1,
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
                    master_id = v_process_record_id
                and master_revision = v_current_revision;

      -- Handle generic product, study, territory and orgentity x-records  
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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                and master_id = v_process_record_id
                and page_id not in ( 2, 50 ); 
 
      -- E-signatures  
        update gom_es
        set
            current_revision = 0
        where
                current_revision = 1
            and es_id = p_process_record_id; -- OBS: Use old record ID
        insert into gom_es (
            current_revision,
            es_complete,
            es_createtime,
            es_id,
            es_master_id,
            es_signing_context,
            es_user_id,
            es_user_login,
            revision
        )
            select
                1,
                es_complete,
                es_createtime,
                es_id,
                v_new_process_record_id,
                es_signing_context,
                es_user_id,
                es_user_login,
                v_new_current_revision + 1
            from
                gom_es
            where
                    revision = v_current_revision
                and es_id = v_process_record_id;
 
      -- Orgentity child form records  
        update gom_orgentities
        set
            current_revision = 0
        where
                current_revision = 1
            and orgentities_id = p_process_record_id; -- OBS: Use old record 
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
            agreement_stop_date_actual,
            agreement_stop_date,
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
                orgentities_createtime,
                v_new_process_record_id,
                orgentities_lastchanged,
                orgentities_name,
                orgentities_postal,
                orgentities_rep_destination,
                orgentities_type,
                v_new_current_revision + 1,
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
                and orgentities_id = v_process_record_id;

        insert into gom_process_master_x_product (
            gxp_revision,
            gxp_master_id,
            gxp_product_id,
            mah,
            databaseholder,
            joint_escalation,
            ccsi_in_place,
            countries,
            blinding_status,
            product_type,
            study_arm
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                gxp_product_id,
                mah,
                databaseholder,
                joint_escalation,
                ccsi_in_place,
                countries,
                blinding_status,
                product_type,
                study_arm
            from
                gom_process_master_x_product
            where
                    gxp_revision = v_current_revision
                and gxp_master_id = v_process_record_id;

        insert into gom_orgentity_x_study (
            org_revision,
            oxs_orgentityid,
            oxs_studyid
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                oxs_studyid
            from
                gom_orgentity_x_study
            where
                    org_revision = v_current_revision
                and oxs_orgentityid = v_process_record_id;

        insert into gom_process_master_x_territory (
            gxt_revision,
            gxt_master_id,
            gxt_territory_id,
            is_primary
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                gxt_territory_id,
                is_primary
            from
                gom_process_master_x_territory
            where
                    gxt_revision = v_current_revision
                and gxt_master_id = v_process_record_id;

        insert into gom_orgentity_x_orgentity (
            oxo_orgentity_revision,
            oxo_orgentity_id,
            oxo_orgentity_linked_id
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                oxo_orgentity_linked_id
            from
                gom_orgentity_x_orgentity
            where
                    oxo_orgentity_revision = v_current_revision
                and oxo_orgentity_id = v_process_record_id;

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
                v_new_process_record_id,
                v_new_current_revision + 1,
                recipient,
                null,
                group_id
            from
                gom_notifications
            where
                    master_id = v_process_record_id
                and master_revision = v_current_revision;

        update gom_agreements
        set
            current_revision = 0
        where
                current_revision = 1
            and master_id = p_process_record_id; -- OBS: Use old record 
        insert into gom_agreements (
            master_id,
            revision,
            agreement_stop_date_actual,
            agreement_address,
            agreement_contact_info,
            orgentities_agreement_reconciliation,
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
            agreement_product_description
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                agreement_stop_date_actual,
                agreement_address,
                agreement_contact_info,
                orgentities_agreement_reconciliation,
                agreement_status_business_rel,
                agreement_type,
                agreement_id,
                agreement_descr,
                agreement_name,
                1,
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
                agreement_product_description
            from
                gom_agreements
            where
                    master_id = v_process_record_id
                and revision = v_current_revision;

        update gom_agreements
        set
            current_revision = 0
        where
                current_revision = 1
            and master_id = p_process_record_id
            and revision = v_new_current_revision; -- OBS: Use old record 
        insert into gom_agreement_x_org (
            agreement_master_id,
            agreement_revision,
            orgentity_id,
            relation
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                orgentity_id,
                relation
            from
                gom_agreement_x_org
            where
                    agreement_master_id = v_process_record_id
                and agreement_revision = v_current_revision;

        insert into gom_process_master_x_assignee (
            gxa_revision,
            gxa_master_id,
            gxa_master_user_id,
            assignment_type_id
        )
            select
                v_new_current_revision + 1,
                v_new_process_record_id,
                gxa_master_user_id,
                assignment_type_id
            from
                gom_process_master_x_assignee
            where
                    gxa_revision = v_current_revision
                and gxa_master_id = v_process_record_id
                and nvl(assignment_type_id, -1) <> 1;

        insert into gom_event_listedness (
            master_id,
            revision,
            product_id,
            event_id,
            license_id,
            datasheet_name,
            assessment
        )
            select
                v_new_process_record_id,
                v_new_current_revision + 1,
                (
                    select
                        c.id
                    from
                        gom_e2br3_g_k c
                    where
                            c.master_id = v_new_process_record_id
                        and c.revision = v_new_current_revision + 1
                        and c.seq_num = (
                            select
                                p.seq_num
                            from
                                gom_e2br3_g_k p
                            where
                                    p.master_id = v_process_record_id
                                and p.revision = v_current_revision
                                and p.id = el.product_id
                        )
                ),
                (
                    select
                        c.id
                    from
                        gom_e2br3_e c
                    where
                            c.master_id = v_new_process_record_id
                        and c.revision = v_new_current_revision + 1
                        and c.seq_num = (
                            select
                                p.seq_num
                            from
                                gom_e2br3_e p
                            where
                                    p.master_id = v_process_record_id
                                and p.revision = v_current_revision
                                and p.id = el.event_id
                        )
                ),
                license_id,
                datasheet_name,
                assessment
            from
                gom_event_listedness el
            where
                    master_id = v_process_record_id
                and revision = v_current_revision;
 
      -- Include E2B references - note that we only copy the reference into the new revision - NOT the actual attachments. These can still be found in previous revisions if needed.    
        insert into gom_attachment (
            id,
            master_id,
            revision,
            title,
            description,
            comments,
            object_store_ref_key,
            file_size
        )
            select
                gom_attachments_seq.nextval,
                v_new_process_record_id,
                v_new_current_revision + 1,
                title,
                description,
                comments,
                v('S3_PROCESSREC_FOLDER')
                || '/'
                || get_unique_key(v_new_process_record_id, v_new_current_revision + 1)
                || '/' -- Generate new basic ref - but no file ref and no copy of the file
                ,
                file_size
            from
                gom_attachment
            where
                    revision = v_current_revision
                and master_id = v_process_record_id
                and comments in ( '1', '2' ); /* Only ICSR references */
	  
	   -- CRS tables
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
                v_new_process_record_id,
                v_new_current_revision + 1,
                prod_code,
                indication_name,
                created_date,
                entity_id,
                last_modified_date
            from
                gom_linked_products
            where
                    linked_master_id = v_process_record_id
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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                    master_id = v_process_record_id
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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                    master_id = v_process_record_id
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
            user_id
        )
            select
                gom_goals_performance_seq.nextval,
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                user_id
            from
                gom_goals_performance
            where
                    master_id = v_process_record_id
                and revision = v_current_revision;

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
                v_new_process_record_id,
                v_new_current_revision + 1,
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
                    master_id = v_process_record_id
                and revision = v_current_revision;

    end if;   -- v_current_revision > 0

    gom_process_master_aud_proc(v_new_process_record_id);
    gom_process_child_aud_proc(v_new_process_record_id);
    gom_process_crossref_aud_proc(v_new_process_record_id);
    gom_orgentities_aud_proc(v_new_process_record_id);
    return v_new_current_revision + 1;
end gom_new_proc_rec_revision;
/

