-- liquibase formatted sql
-- changeset HALO:1764324927163 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_icsr_data_insert.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_icsr_data_insert.sql:null:3c8793d31b25c1fff626e94a8787a0de344b8e6c:create

create or replace procedure halo.gom_e2br3_icsr_data_insert /****************************************************************************************************************** 
File Name     : GOM_E2BR3_ICSR_DATA_INSERT 
Purpose       : To import JSON data to HALO DB using restful function as part of HALO 2.3 Release 
Input         : JSON Format data 
Created By    : SHOBHA KASHYAP 
Last modified : Version-1, Shobha Kashyap, 30-Sep-2020 
                Version-2, Peter Stroyer Pallesen, 14-12-2020 Updated procedure to return the new master_id for newly created ICSR records 
                Version-3, Peter Stroyer Pallesen, 25-01-2021 Updated to avoid import of blank reporter records (CSSERVICE-135488) 
                Version-4, Peter Stroyer Pallesen, Updated type of H.1 and h_5_r_1a from VARCHAR2 to CLOB (CSSERVICE-136184) 
                Version-5, Peter Stroyer Pallesen, CSINCIDENT- 136556 (Literature attachments) | CSINCIDENT- 136467 (Reporter organization): 
                Limit C.2.R.x to only import allowed number of chars., combining non-unique records in LITERATURE_INFO_C_4_R into one entry in HALO, concatenating the authors (separating multiple authors with ","). 
                Version-6, Peter Stroyer Pallesen, Auto-calculate c.1.1 if blank added (CSSERVICE-136662) 
                Version-7, Peter Stroyer Pallesen, Updated import of causality to avoid import if product or event is not present (CSSERVICE-137554) 
                Version-8, 28-08-2021, Peter Stroyer Pallesen, Updated to use GOM_ADD_ATTACHMENT and addition of p_presigned_url_list and p_presigned_filename_list 
                            c_1_2 updated to  to_timestamp_tz(case_rec.c_1_2, 'YYYYMMDDHH24MISSTZHTZM'), JIRA HAL-37 
                            Updated to streamline SEQ numbers 
                Version-9, 2021/09/22 - DAL - Added MHRA specific fields to GOM_E2BR3_D + GOM_E2BR3_E + GOM_E2BR3_G_K (HAL-137) 
                V.10       2021/10/04 - DAL - Process Custom MHRA Fields section as key/value pairs 
                V11        2021/10/26 - DAL - Populate ID numbers from Sequences.  Set new SEQ_NUM field to the one from HL7.  20211-11-21 Fixed bug missing FKs! 
                V12        2021/11/15 - PSP - Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233 
                V12.1      2021/11/22 - PSP - Added Defective Medicine and E-cigarette workflow split logic 
                V12.2      2021/11/24 - PSP - Disabled check of product/event existence 
                V13        2021/11/25 - DAL - Reverted ICSR_IDs at Martin's request.  Top-level ICSR blocks (e.g. Drug) use MASTER_ID + REVISION again as FKs. 
                V13.1      2021/12/03 - PSP - Removed Case_ID variables as these were not used. Removed null-check on Reporter section (sender system should not send blank records - if they do, it should be handled with validation rules) 
                                              Updated literature logic  
                V13.2      2021/12/07   PSP - Added import of original source files (JIRA HLP-336). Added import of type according to switches. 
                V13.3      2021/12/12   PSP - Added call to auto-routing and validation 
                V13.4      2021/12/15   PSP - Added default value for c.1.8.2 (first sender) using switch 
                V13.5      2022/01/02   PSP - Added Nullification logic ( HLP-87) 
                V13.6      2022/01/04   PSP - Updated to use gom_master_metadata instead of the custom ADR tables (obsolete) TO BE UPDATED 
                V13.7      2022/03/30   PSP - Updated to align with new code list setup for c_2_r_4 (qualification) 
                V13.8      2022/03/30   PSP - Removed nullification logic (moved to duplicate search automation)
                v13.9      2022/04/01   PSP - Removed call to ICSR coding. This is now configurable as a task action automation
                v13.10     2022/04/04   PSP - Added additional format support for c_1_2 for backward compatibility 
                v13.11     2022/04/26   PSP - Updated qualification mapping due to JIRA HLP-1056 (OBS NOT FINAL SOLUTION - JUST A WORKAROUND). Updated date formatting of c.1.2 (length 19/22 bug fix)
                                              Updated the unique_safety_db_id to use drug_name_override instead. Added sorting based on SEQ_NUM for processing of events and products
                                              Added p_source_system_ref
                                              Added Expiration date (g.k.4.r.cn.1), added SORT_ORDER for products
                                              Updated conversion of ICH code for causality mapping to TEXT
                                              Fixed error in c_2_r_4 (should not decode - just insert raw value)
                                              Calculation of priority moved to the end of the intake process
                                              Calculation of causality assessment for Chinese fields added
                                              Added MPID_TARGET_OVERRIDE to drugs and past-drug history fields
                                              Added pharm form logic (codelist) and auto-mapping of route- and pharm form text to code lists
                                              Added decoding of mpid_target_override (attempt to code as b2 and then default to c3 if null)
               v13.12      2022/06-05   PSP Minor update to skip import of MPID override for Suspect products  JIRA HLP-1283
               V13.13      2022/06/06   PSP Minor update to add sortorder for Events JIRA HLP-1609
               V13.14      2022/07/19   PSP Updated to force Patient Age trigger to run (JIRA HLP-1708)
               V14         2022/07/19   DAL Transformed into a package - necessary in order to make lookup functions public for SQL.
               V14.1       2022/09/27   PSP  https://insife.atlassian.net/browse/HLP-2372 - Updated workflow routing logic (added p_wf_task_id) 
******************************************************************************************************************/ (
    p_json_text               in clob,
    p_master_id               in number,
    p_revision                in number,
    p_dml_type                in varchar2,
    p_new_master_id           out number,
    p_presigned_url_list      out clob,
    p_presigned_filename_list out clob,
    p_wf_task_id              in number
) as
begin
   -- Call the equivalent procedure in a package instead
    icsr_import_xml.gom_e2br3_icsr_data_insert(
        p_json_text               => p_json_text,
        p_master_id               => p_master_id,
        p_revision                => p_revision,
        p_dml_type                => p_dml_type,
        p_new_master_id           => p_new_master_id,
        p_presigned_url_list      => p_presigned_url_list,
        p_presigned_filename_list => p_presigned_filename_list,
        p_wf_task_id              => p_wf_task_id
    );
end;
/

