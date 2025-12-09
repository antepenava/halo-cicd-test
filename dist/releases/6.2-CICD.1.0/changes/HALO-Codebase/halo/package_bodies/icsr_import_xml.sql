-- liquibase formatted sql
-- changeset HALO:1764324752039 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\icsr_import_xml.sql
-- sqlcl_snapshot src/database/halo/package_bodies/icsr_import_xml.sql:null:2c54b24fc4cd569ecfa1e9804d2d5a1127282cfe:create

create or replace package body halo.icsr_import_xml as
/******************************************************************************
   NAME:       ICSR_IMPORT_XML
   PURPOSE:    To import JSON data to HALO DB using restful function as part of HALO 2.3 Release 
   AUTHOR:     David Lomax (package).
   ORIGINAL AUTHOR:  SHOBHA KASHYAP 
 
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   5.31       2055-JUN-06 MG         133. CUST-1419- Updated C block to import N_1_5 field (GK: Backported from MHRA)
   5.30       2025-FEB-24 LS         132. HLP-7363: Taken all querys for setting variables out of branch "IF UPPER (l_dml_type) <> 'UPDATE', added new update statement for gom_process_master to update MASTER_TITLE and MASTER_TYPE, changed logic to look C_1_3 to populate Report Type
   5.29       2025-FEB-21 MG         131. HLP-12533: N_1_5 ingested in Batch_date column present in GOM_E2BR3_C table.
   5.28       2025-FEB-02 GK         130. HLP-12035: Setting the LOCAL_LANGUAGE_CODE columns inside the GOM_PROCESS_MASTER table based on the value of E_I_1_1B inside the XML
   5.27       2025-JAN-09 AP         129. HLP-6315: Added c_5_1_r_3 to STUDY_INFO_C_5_1_R-block.
   5.26       2024-NOV-28 CSP        128. HLP-11035: Added "replace" statement to GOM_ADD_ATTACHMENT call to clean forward slash to underscore.
   5.25       2024-OCT-23 AG         127. HLP-9190: Chnaged the parsing method of g_k_device and similar_incident.
   5.24       2024-OCT-21 CSP        127. HLP-10588/HLP-10422: Reverted change from 5.23. Instead, C.2.r.3 will be copied to GOM_PROCESS_MASTER_X_TERRITORY.IS_PRIMARY if not already set.
   5.23       2024/10/16  CSP        126. HLP-10588: Set gom_process_master.local_language_code to primary reporter country, c_2_r_3, if value is not 'EN' or 'ENG'
   5.22       2024/10/08  Aryan      125. HLP-9190: Added all the new fields from batch 1 to 10c.   
   5.21       2024/09/19  lomaxd     124. HLP-10424: Batch 8 Data elements removes H_*_LOCAL fields, deduplicates localtext fields in GOM_E2BR3_D_7_1_R, GOM_E2BR3_D_9_2_R, GOM_E2BR3_D_9_4_R.
   5.20       2024/09/11  LM         123. HLP-9346: Updated a part of a code with procedure GOM_ADD_ICSR_WWUID for populating c_1_1 and c_1_8_1																																			  
   5.19		  2024/09/09  CSP        122. HLP-9174/CUST-535: Use l_preserveTimestamps to control element C_1_5
   5.18		  2024/09/09  CSP        121. HLP-9174/CUST-534: Use l_preserveTimestamps to control element C_1_4
   5.17       2024/09/04  AP         120. HLP-9190: Added INCIDENT_ADDITIONAL_NOTES to the package.
   5.16       2024/09/04  AP         119. HLP-9190: Added INCIDENT_DRUG_PHARM_FORM_DESCRIPTION_LOCAL to the package.
   5.15       2024/09/04  AP         118. HLP-9190: Added INCIDENT_IMDRF_CODE_MISSING to the package.
   5.14       2024/09/04  AP         117. HLP-9190: Added INCIDENT_PATIENT_MEDICAL_HISTORY_COMMENT_LOCAL tp the package.
   5.13       2024/09/04  AP         116. HLP-9190: Added INCIDENT_SAFETY_RECEIVED_DATE to the package.
   5.12       2024/09/03  AP         115. HLP-9190: Added INCIDENT_SENDER_NULLIFICATION_REASON_LOCAL to the package.
   5.11       2024/09/03  AP         114. HLP-9190: Added INCIDENT_CORONA_CONFIRMED_FLAG to the package.
   5.10       2024/09/03  AP         113. HLP-9190: Added INCIDENT_PATIENT_DEATH_CAUSE_DETERMINED_DESCRIPTION_LOCAL to the package.
   5.09       2024/09/03  AP         112. HLP-9190: Added INCIDENT_PATIENT_DEATH_CAUSE_REPORTED_DESCRIPTION_LOCAL to the package.
   5.08       2024/09/03  AP         111. HLP-9190: Added INCIDENT_PATIENT_DRUG_HISTORY_PHARM_FORM_DESCRIPTION_LOCAL to the package.
   5.07       2024/09/03  AP         110. HLP-9190: Added INCIDENT_PATIENT_DRUG_HISTORY_INTENDED_USE_NAMEPART to the package.
   5.06       2024/09/03  AP         109. HLP-9190: Added INCIDENT_PATIENT_DRUG_HISTORY_CONTAINER_NAMEPART to the package.
   5.05       2024/09/03  AP         108. HLP-9190: Added INCIDENT_PARENT_DRUG_HISTORY_FORMULATION_FREETEXT_DESCRIPTION_LOCAL to the package.
   5.04       2024/09/03  AP         107. HLP-9190: Added INCIDENT_PARENT_MEDICAL_HISTORY_COMMENT_LOCAL to the package.
   5.03       2024/09/03  AP         106. HLP-9190: Added INCIDENT_PATIENT_STUDY_NUM to the package.
   5.02       2024/09/03  AP         105. HLP-9190: Added INCIDENT_PATIENT_PREGNANCY_DESCRIPTION_LOCAL to the package.
   5.01       2024/09/03  AP         104. HLP-9190: Added INCIDENT_PATIENT_MEDICAL_INSTITUTION_LOCAL to the package.
   5.0        2024/09/03  AP         103. HLP-9190: Added INCIDENT_PATIENT_NUM_PATIENTS_INVOLVED to the package.
   4.99       2024/09/03  AP         102. HLP-9190: Added INCIDENT_PATIENT_INCISION_SITE to the package.
   4.98       2024/09/03  AP         101. HLP-9190: Added INCIDENT_PATIENT_HEALTH_EFFECT_IMDRF_CODE_MISSING to the package.
   4.97       2024/09/03  AP         100. HLP-9190: Added INCIDENT_PATIENT_CONCOMITANT_THERAPIES_DESCRIPTION_LOCAL to the package.
   4.96       2024/09/03  AP         99. HLP-9190: Added INCIDENT_PATIENT_MEDCIAL_HISTORY_DESCRIPTION_LOCAL to the package.
   4.95       2024/09/03  AP         98. HLP-9190: Added INCIDENT_PARENT_IDENTIFICATION_LOCAL to the package.
   4.94       2024/09/03  AP         97. HLP-9190: Added INCIDENT_PATIENT_FULL_NAME_LOCAL to the package.
   4.93       2024/09/03  AP         96. HLP-9190: Added INCIDENT_PATIENT_CORONA_CONFIRMED_FLAG to the package.
   4.92       2024/09/03  AP         95. HLP-9190: Added INCIDENT_REPORTER_ID to the package.
   4.91       2024/09/03  AP         94. HLP-9190: Added INCIDENT_REPORT_MEDIA to the package.
   4.90       2024/09/03  AP         93. HLP-9190: Added INCIDENT_STUDY_TYPE_OTHER_ID to the package.
   4.89       2024/09/03  AP         92. HLP-9190: Added INCIDENT_CAUSALITY_ASSESSMENT to the package.
   4.88       2024/09/02  AP         91. HLP-9190: Added INCIDENT_PATIENT_DRUG_HISTORY_CONDITION_TYPE to the package.
   4.87       2024/09/02  AP         90. HLP-9190: Added INCIDENT_PATIENT_DRUG_HISTORY_CONDITION_TYPE
   4.86       2024/09/02  AP         89. HLP-9190: Added INCIDENT_DRUG_DOSE_EXPIRATION_DATE to the package.
   4.85       2024/09/02  AP         88. HLP-9190: Added INCIDENT_EVENT_INFECTION_FLAG to the package.
   4.84       2024/09/02  AP         87. HLP-9190: Added INCIDENT_PARENT_RACE to the package.
   4.83       2024/09/02  AP         86. HLP-9190: Added INCIDENT_PATIENT_IS_PREGNANT_FLAG to the package.
   4.82       2024/09/02  AP         85. HLP-9190: Added INCIDENT_PATIENT_PREGNANCY_FLAG to the package.
   4.81       2024/09/02  AP         84. HLP-9190: Added INCIDENT_STUDY_PROTOCOL_ID to the package.
   4.80       2024/09/02  AP         83. HLP-9190: Added INCIDENT_STUDY_CENTER to the package.
   4.79       2024/09/02  Aditya(AP) 82. HLP-9190: Added INCIDENT_CENTRAL_RECIEVED_DATE to the package.
   4.78       2024/08/06  GK         81. NVS-1382/HLP-9835: Automatic Population of Master Type as "Literature Case" and C_1_3 based on c.4.r.1 in E2B xml file and implemented config switch 
   4.77       2024/07/29  GK         80. HLP-8681: Added TO_CLOB before inserts to DATAELEMENT_VALUE
   4.76       2024/07/15  VK         79. HLP-9907: Added new table to store the raw C.1.2 so we can send the same value out in acks
   4.75       2024/05/08  VK         78. HLP-8110: Removed overwriting of WWUID
   4.74       2024/04/17  VK         77. HLP-8618: Added derived units for f.r.4 and f.r.5 fields
   4.73       2024/02/21  VK         76. HLP-8049: Updated custom block parsing to only occur if there are custom tags in the JSON
   4.72       2024/06/07  lomaxd     75. HLP-8402: Added missing fields for INTERMEDIARY + INTERMEDIARY_TYPE under C.2.r.
   4.71       2024/06/04  PSP        74. HLP-9370: Updated to set the master_orgentity_id to value of l_receiver if not already populated.
   4.70       2024/06/03  lomaxd     73. HLP-8402: Consolidate into main branch.
   4.68       2024/06/01  PSP        72. Corrected update of c_1_3 (should just insert case_rec.c_1_3)                  
   4.67       2024/04/09  MG         71. NVS-911: Added HCPREPORTED field
   4.66       2024/03/19  PSP        70. NVS-942/HLP-8402: - Added Intermediary (gom_E2br3_c)  
   4.65       25/05/2024  PSP        69. HLP-9120: Added MASTER_TYPE  
   4.64       2024/05/14  PSP        68. HLP-9113: Updated logic for type mapping (now using both c.3.1 sender type and the existing system switch to determine type mapping)
   4.63       2024/04/30  AJ         67. HLP-8871: Updated study_id and C_5_4_KR_1 for GOM_E2BR3_C table.
   4.62       2024/04/18  PSP        66. HLP-6241: Updated h_5_r_1b to support both 2- and 3 char ISO codes
   4.61       2024/04/10  PSP        65. HLP-7498: Updated package ICSR_IMPORT_XML (import mapping for g_k_9_i_2_r_1, g_k_9_i_2_r_3) to use the new column to map the incoming ICH values.      
   4.60       2024/04/08  CA         64. HLP-8144: Add gom_e2br3_c.central_receipt_date handling
   4.59       2024/02/26  AJ         62. HLP-8254: Updated gom_e2br3_g_k section to force population of seq_num and sort_order if not provided.
   4.58       2024/02/19  PSP        61. HLP-7301: Added STUDY_ID and Moved the population of the parameter v_new_ICSR_ID out of the INSERT only block (Otherwise the update of the C-block fails)  
   4.57       2024/02/16  VK         60. HLP-7828: Updated the C-block immport to first import the fields required by the ack
   4.56       2024/02/06  VK         59. HLP-7688: Removed the substring function in front of some inserts, so that import fails if XMLs contain longer than expected values. Added ack message to error handeling
   4.55       2024/02/02  VK         58. HLP-7794: update regex for WWUID validation to be more lenient
   4.54       2024/02/01  VK         57. HLP-7828: Removed datatype filters from the JSON parsing step so that we raise errors for those. Added Import error tag for cases that fail any step
   4.53       2024/01/16  lomaxd     56. HLP-6247: Fixed error when custom key/value pairs are absent whilst testing submitr3json.
   4.52       2024/01/15  lomaxd     55. HLP-7738: Removed NVL for MPID_TARGET_OVERRIDE lookup on WHODD which causes severe performance issue.
   4.51       2023/12/04  VK         54. HLP-7133: Removed NVL that inserted NI if seriousness criteria was left blank4
   4.50       2023/11/22  Amit       53. HLP-6312: Added missing tag F_R_4_UNIT and F_R_5_UNIT into LAB_F_R.
   4.49       2023/11/07  PSP        52. HLP-7002: Added all meddra levels to Death causes (d.9.2.r and d.9.4.r)
                                         HLP-6976: Corrected wrong table reference in the Datasheet listedness section (GOM_E2BR3_E -> GOM_E2BR3_G_K). Added E_I_ONSET_LATENCY
   4.48       2023/10/16  JD         51. HLP-6142: use E2B_IDENTIFIER configured for owner org to build the wwuid (HLP-6584 / HLP-6756)
   4.47       2023/10/16  PSP        50. HLP-6142: Added default logic for core fields (based on switches)   
   4.46       2023/10/09  PSP        49. HLP-6280: Updated logic for pregnancy keyword to ensure sync.
   4.45       2023/10/01  PSP        48. HLP-6330: Added all MedDRA levels for patient and parent past hist.   
   4.44       2023/09/04  PSP        47. HLP-6274: Updated literature import to accept blank filename (ref. only - no attachment)   
   4.43       2023/10/01  PSP        46. HLP-6280: Re-instated keyword import logic and updated update logic for the same. Added Pregnancy keyword.
   4.42       2023/08/30  PSP        45. HLP-6258: Added switch logic for "R3 Timestamps and identifiers" (defaults to yes for backwards comp.)   
   4.41       2023/08/22  VK         44. HLP-6132: C_1_6_1 should never be null
   4.40       2023/08/17  jak        43. HLP-5632: To determine where to get sender/receiver id based on a system parameter.  BATCH - N.1.3 and N.1.4, MESSAGE - N.2.R.2 and N.2.R.3
   4.39       2023/08/15  lomaxd     42. HLP-6030: Merged changes.
   4.38       2023/08/10  jak        41. HLP-6030: Change auto calculation of c.1.1 if invalid, added logic to reassign c.1.8.1 if invalid, set master_title to NULL if autocalculate is set in workflow.
   4.37       2023/07/20  belcics    40. lost (MERGED AGAIN) --> Version 4, Peter Stroyer Pallesen, 30-Dec-2020: Added E_I_INTENSITY, updated g_k_2_5 logic (CSSERVICE-134520) --> Added back 20-Jul-2023 SB
   4.36       2023/08/14  psp        39. HLP-6045: Added reset of all variables at the top of the dosage loop (l_adminRoute_name and l_pharmForm_name / l_pharmForm_EDQM was missing)     
   4.35       2023/08/02  VK         38. HLP-5828: Change that sender is selected from orgentity groups primatily 
   4.34       2023/07/28  VK         37. HLP-5817: Change the HCPACKPERMSION tag to match the JSON value
   4.33       2023/07/07  lomaxd     36. HLP-5528: Add Event/Reaction extra level fields: E_I_2_1B_PT_CODE + E_I_2_1B_HLT_CODE + E_I_2_1B_HLGT_CODE + E_I_2_1B_SOC_CODE
   4.32       2023/07/06  jak        35. HLP-5632: Changed to use batch level from report level as EMA forwards report as is so not reflecting that file came from EMA except at batch level and ACK needs to be send to the batch sender not the report level sender.
   4.31       2023/06/22  psp        34. HLP-5341: Updated iso language conversion to ignore case (e.i.1.1b and h.5.r.1b) 
   4.30       2023/06/15  lomaxd     34. Tidied Pharm Form + Admin Route EDQM lookups.  2nd fix on top of Stjepan's change.  Fixed merge mistake.
   4.29       2023/06/21  psp        33. Modified the rounding of numbers for d_3 and d_10_4 (weight) - these do support decimal numbers up to 2 digits in HALO  
   4.28       2023/06/19  Stjepan B. 32. Update of PRODUCT_DOSE_G_K_4-block after Peter's update in Version 4.27
   4.27       2023/06/06  psp        31. HLP-5211, updated the logic for conversion of c_1_2 to add exception handling (for unknown formats). Updated logic for pharm form and ROA     
   4.26       2023/06/04  psp        30. HLP-5091, Updated inserts to GOM_MASTER_METADATA to skip last_modified_date as this is now a virtual column.
   4.25       2023/06/01  psp        29. HLP-5161: Literature import logic updated - removing special characters in the lit. reference     
   4.24       2023/05/31  Stjepan B. 28. HLP-4892 + HLP-4890: PRODUCT_DOSE_G_K_4-block rework as EDQM term IDs should go to G_K_4_R_9_2B, G_K_4_R_10_2B columns, and MPD_ST_PHARM_FORM_ID, MPD_ST_ADMIN_ROUTE_ID go to G_K_4_R_9_1_CODELIST and G_K_4_R_10_1_CODELIST
   4.23       2023/05/14  psp        27. HLP-4023: Updated to ensure that sender/org. dest is also set for update scenarios (in gom_process_master)
   4.22       2023/05/11  psp        26. HLP-4823: Corrected the EU part json element name in g_k table (before: with hypen, now: with underscore)   
   4.21       2023/04/28  lomaxd     25. HLP-4382: Changed the missing tag names so that Christian doesn't have to.
   4.2        2023/04/27  lomaxd     24. HLP-4382: Added missing ICH fields for Dosage Admin Route, Pharm Form and parent Pharm Form Code and Version/Date.
   4.1        2023/04/19  lomaxd     23. HLP-4662: Set LAST_MODIFIED_DATE throughout to avoid dependency on trigger for DWH. 
   4.0        2023/04/14  psp        22. HLP-4622: Added EU fields for past drug and parent past drug sections. Added get_mimetype function for attachment addition.
   3.9        2023/04/11  psp        21. HLP-4427: c.1.2 handling update to support 16 char long date formats.     
   3.8        2023/04/05  psp        20. HLP-4889: c_1_6_1_r updated to skip the "Additional document" type when inserting XML attachments (Source documents)
   3.7        2023/04/02  PSP        19. HLP-4488: Added support for 3-char lang. codes      
   3.6        2023/03/29  PSP        18. HLP-4383: Added EU extension fields to the G.K section (product parts) + Added additional time formats to c.1.2 (HLP-4162)
   3.5        2023/03/22  lomaxd     17. HLP-3444: Extension fields for MHRA (RedAnt)
   3.4        2023/03/21  AJ     	 16. HLP-4184: Changed to score type from 3(AI type) to 4.
   3.3        2023/03/20  lomaxd     15. HLP-4254: DKMA Custom fields.
   3.2        2023/03/16  lomaxd     14. HLP-4220: Also import Override + Migration fields.
   3.1        2023/03/16  lomaxd     13. HLP-4195: Revision was not set.  Fixed.
   3.0        2023/03/11  PSP,       12. HLP-4161: Updated to PROCEDURE GOM_E2BR3_ICSR_DATA_INSERT to use the SDB_WF_NEW_TASK_INSTANCE procedure to create new instances. This allow to run automations async. (after creating the record - without this, routings might not work in all scenarios)
   2.4        2023/02/26  PSP/DL     11. HLP-3447: Updated route of admin code list mapping to support ICH.  DL merged PSP with lost PG changes.
   2.3        2023/02/17  PG         10. HLP-3896: Added uuid generated at AWS as a custom field to metadata table. This will bind end to end process and can be leveraged to return request response to client. 
   2.2        2023/01/30  lomaxd     9. HLP-3274: Increased length of GOM_E2BR3_C_2_R.REPORTEREMAILADDRESS to 255, and added GOM_E2BR3_C_2_R.REPORTER_FAX
   2.1        2023/01/29  PSP        8. HLP-3641: Updated to allow many:1 mapping between normal causality and CN causality    
   2.0        2023/01/06  PSP        7. HLP-2643: Added mime-type lookup for file types     
   1.05       2022/09/30  GUPTAP     6. HLP-2430: Added import for PATIENTETHNICITY and PARENTAGEGROUP
   1.04       2022/09/26  lomaxd     5. Cleaned PSP commit
   1.03       2022/09/06  lomaxd     4. Fixed bad spelling of Autospy --> Autopsy
   1.02       2022/08/09  lomaxd     3. Cleaned bad formatting
   1.01       2022/07/20  lomaxd     2. Cleaned Logging calls
   1.0        2022/07/19  lomaxd     1. Created this package
 
Original history of old Procedure:
 
   Version-1, Shobha Kashyap, 30-Sep-2020 
   Version-2, PSP, 14-12-2020 Updated procedure to return the new master_id for newly created ICSR records 
   Version-3, PSP, 25-01-2021 Updated to avoid import of blank reporter records (CSSERVICE-135488) 
   Version-4, PSP, Updated type of H.1 and h_5_r_1a from VARCHAR2 to CLOB (CSSERVICE-136184) 
   Version-5, PSP, CSINCIDENT- 136556 (Literature attachments) | CSINCIDENT- 136467 (Reporter organization): 
   Limit C.2.R.x to only import allowed number of chars., combining non-unique records in LITERATURE_INFO_C_4_R into one entry in HALO, concatenating the authors (separating multiple authors with ","). 
   Version-6, PSP, Auto-calculate c.1.1 if blank added (CSSERVICE-136662) 
   Version-7, PSP, Updated import of causality to avoid import if product or event is not present (CSSERVICE-137554) 
   Version-8, 28-08-2021, PSP, HAL-37: Updated to use GOM_ADD_ATTACHMENT and addition of p_presigned_url_list and p_presigned_filename_list 
              c_1_2 updated to  to_timestamp_tz(case_rec.c_1_2, 'YYYYMMDDHH24MISSTZHTZM'), JIRA 
              Updated to streamline SEQ numbers 
   Version-9, 2021/09/22 - DAL - HAL-137: Added MHRA specific fields to GOM_E2BR3_D + GOM_E2BR3_E + GOM_E2BR3_G_K 
   V.10       2021/10/04 - DAL - Process Custom MHRA Fields section as key/value pairs 
   V11        2021/10/26 - DAL - Populate ID numbers from Sequences.  Set new SEQ_NUM field to the one from HL7.  2021-11-21 Fixed bug missing FKs! 
   V12        2021/11/15 - PSP - HLP-233: Updated to align with changes to gom_orgentities (reporting destination details) 
   V12.1      2021/11/22 - PSP - Added Defective Medicine and E-cigarette workflow split logic 
   V12.2      2021/11/24 - PSP - Disabled check of product/event existence 
   V13        2021/11/25 - DAL - Reverted ICSR_IDs at Martin's request.  Top-level ICSR blocks (e.g. Drug) use MASTER_ID + REVISION again as FKs. 
   V13.1      2021/12/03 - PSP - Removed Case_ID variables as these were not used. Removed null-check on Reporter section (sender system should not send blank records - if they do, it should be handled with validation rules) 
                            Updated literature logic  
   V13.2      2021/12/07   PSP - Added import of original source files (JIRA HLP-336). Added import of type according to switches. 
   V13.3      2021/12/12   PSP - Added call to auto-routing and validation 
   V13.4      2021/12/15   PSP - Added default value for c.1.8.2 (first sender) using switch 
   V13.5      2022/01/02   PSP - HLP-87: Added Nullification logic 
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
   v13.12      2022/06-05   PSP HLP-1283: Minor update to skip import of MPID override for Suspect products
   V13.13      2022/06/06   PSP HLP-1609: Minor update to add sortorder for Events
   V13.14      2022/07/19   PSP HLP-1708: Updated to force Patient Age trigger to run
   V14         2022/07/19   DAL Reformatted to make it legible and supportable!
   V14.1       2022/07/19   DAL Fixed CUSTOM tag persistence, Fixed Events bug persistence
   V14.2       2022/07/31   PSP: HLP-1350: Added GOM_EVENT_LISTEDNESS support
   V14.3       2022/08/02   PSP  HLP-1933: Updated WhoDrug formatting to accept non-nummeric WhoDrug numbers     
   V14.4       2022/08/03   PSP: HLP-1349: Minor update to the seq num handling for Event listedness
   V14.5       2022/09/27   PSP: HLP-2372: Updated workflow routing logic (added p_wf_task_id), 
                                 HLP-2373: Updated minor bug in substring of REPORTEREMAILADDRESS and causality decoding
   V14.6       2022/12/12   PSP  HLP-3118: Updated datatype of h_3 and h_4, update logic to find org. to take the FIRST hit on E2B identifier (previously we took the latest) 
 
******************************************************************************/
 
 
   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;
 
   -- *************************************************** HELPER FUNCTIONS: CODE TO ID ***************************************************

    function get_boolean_id (
        p_text in varchar2
    ) return number is

        v_text   varchar2(60 char) := upper(trim(p_text));
        v_result number := null;
    begin
        log_info('GET_BOOLEAN_ID', 'v_text=' || v_text);
        if ( v_text like 'Y%' )
        or ( v_text like 'T%' ) then
            v_result := 1;
        end if;

        if ( v_text like 'N%' )
        or ( v_text like 'F%' ) then
            v_result := 0;
        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_BOOLEAN_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_boolean_id;

    function get_intermediary_id (
        p_text in varchar2
    ) return number is
        v_text   varchar2(60 char) := trim(p_text);
        v_result number := null;
    begin
        log_info('GET_INTERMEDIARY_ID', 'v_text=' || v_text);
        select
            lv_numval1
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = 104423
            and lv_charval1 = v_text
        order by
            lv_charval1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_INTERMEDIARY_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_intermediary_id;

    function get_intermediary_type_id (
        p_text in varchar2
    ) return number is

        v_text   varchar2(60 char) := upper(trim(p_text));
        v_result number := null;
    begin
        log_info('GET_INTERMEDIARY_TYPE_ID', 'v_text=' || v_text);
        select
            lv_numval1
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = 104423
            and lv_charval1 = v_text
        order by
            lv_charval1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_INTERMEDIARY_TYPE_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            return v_result;
    end get_intermediary_type_id;

    function get_condition_type_id (
        p_text in varchar2
    ) return number is
        v_text   varchar2(60 char) := trim(p_text);
        v_result number := null;
    begin
        if p_text is null then
            v_result := null;
            return v_result;
        end if;
        log_info('GET_CONDITION_TYPE_ID', 'v_text=' || v_text);
        begin
            select
                lv_numval1
            into v_result
            from
                gom_lv lk
            where
                    lk.lv_refid = 809
                and lv_charval1 = v_text
            order by
                lv_charval1;

        exception
            when no_data_found then
                v_result := null;
            when others then
             -- Log Error
                log_error('GET_CONDITION_TYPE_ID',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                v_result := null;
        end;

        return v_result;
    end get_condition_type_id;

    procedure gom_e2br3_icsr_data_insert (
        p_json_text               in clob,
        p_master_id               in number,    -- DL: Not really used
        p_revision                in number,    -- DL: Not really used
        p_dml_type                in varchar2,
        p_new_master_id           out number,
        p_presigned_url_list      out clob,
        p_presigned_filename_list out clob,
        p_wf_task_id              in number -- If provided, this proc. is not scheduling the record - it is only used for getting the proper WF ID. If not provided, the default system config. switches are used to route the case
    ) is

        l_record_prefix             varchar2(255 char) := halo.gom_get_common_profile_value('Medicine Intake', 'Record prefix');
        l_s3folder                  varchar2(1000 char) := halo.gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER'
        );
        l_send_receive_id_level     varchar2(10 char) := halo.gom_get_common_profile_value('Medicine Intake', 'R3 SENDER RECEIVER ID ICSR LEVEL'
        );
        l_preservetimestamps        varchar2(10 char) := nvl(
            halo.gom_get_common_profile_value('R3 Timestamps and identifiers', 'Preserve original timestamps and case identifier'),
            'Yes'
        );
        l_default_wf_id             number := halo.gom_get_common_profile_value('Medicine Intake workflow routing', 'Default');
        l_default_type_id           number := halo.gom_get_common_profile_value('Medicine Intake type mapping', 'Default');
        l_wf_id                     number;
        l_wf_title_overwrite_tag    varchar2(50 char) := null;
        l_wf_task_id                number := p_wf_task_id;
        l_type_id                   number;
        l_master_type               gom_lv.lv_charval1%type;
        l_json_text                 clob;
        errorstring                 varchar2(2000);
        l_new_master_id             number;
        l_revision                  number;
        l_master_title              varchar2(255 char);
        l_dml_type                  varchar2(10);
        l_wwuid                     varchar2(100);
        l_wwuid_valid               number;
        l_c_1_8_1_valid             number;
        l_c_1_8_1                   varchar2(100);
        l_c_1_1                     varchar2(100);
        l_prod_count                number;
        l_id                        number;
        l_presigned_url_list        clob;
        l_presigned_filename_list   clob;
        l_presigned_separator       varchar2(2) := '';
        l_receiver                  varchar2(100);
        l_receiver_err              varchar2(200);
        l_sender                    varchar2(100);
        l_sender_err                varchar2(200);
        l_source_file_url           varchar2(4000);
        l_source_file_blob          blob;
        l_wf_task_instance_id       number;
        l_report_type               varchar2(500);
        l_transmissiondate          varchar2(20);
        l_central_receipt_date      date;
        l_lcrd                      number;
        l_adminroute                number;
        l_parentadminroute          number;
        l_pharmform                 number;
        l_pharmform_edqm            varchar2(500);
        l_adminroute_edqm           varchar2(500);
        l_adminroute_name           varchar2(4000);
        l_pharmform_name            varchar2(4000);
        l_mimetype                  gom_lv.lv_charval3%type;
        l_c_1_2                     timestamp;
        l_wwuid_rec_org             number;
        l_wwuid_sender_id           varchar(100);
        l_icsr_ver                  varchar2(3);
        l_check                     number;
        v_new_icsr_id               number;
        v_new_event_id              number;
        l_prim_rep_qual             number := -1;   -- NVS-911
        l_hcp_reported              number;
        v_intermediary_id           number;   -- HLP-8402
        v_intermediary_type_id      number;   -- HLP-8402
        v_condition_type_id         number;
        v_due_date                  date;   -- AG

        l_del_date                  number;   --Aditya
        l_neonate_del_date          date;
        l_safety_received_date      timestamp;
        l_created_date              timestamp;
        l_adv_event_from_date       date;
        l_adv_event_to_date         date;
        l_mfr_awareness_date        date;
        l_report_next_date          date;
        l_report_date               date;
        l_implanted_date_to         date;
        l_implanted_date_from       date;
        l_explanted_date_to         date;
        l_explanted_date_from       date;
        l_dev_return_to_mfr         date;
        l_dev_mfr_date_local        date;
        l_dev_mfr_date              date;
        l_dev_expiry_date           date;
        l_dev_last_maintain_date    date;
        l_start_date                date;
        l_end_date                  date;
        l_literature_references_ind number := 0; -- GK, NVS-1382/HLP-9835
        l_c_1_3                     gom_e2br3_c.c_1_3%type; -- GK, NVS-1382/HLP-9835
        l_master_wf_id              gom_process_master.master_wf_id%type; -- GK, NVS-1382/HLP-9835

        l_e_i_1_1b                  gom_process_master.local_language_code%type; -- GK, HLP-12035
    begin
        gom_set_session_tz;
        l_json_text := p_json_text;
        l_new_master_id := p_master_id;
        l_revision := p_revision;
        l_dml_type := p_dml_type;
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Source ICSR Import process started: ');
        dbms_lob.createtemporary(l_presigned_url_list, false);
        dbms_lob.createtemporary(l_presigned_filename_list, false);
        dbms_lob.createtemporary(l_source_file_blob, false);
        begin
            for case_rec in (
                select
                    j.*,
                    decode(
                        upper(l_send_receive_id_level),
                        'BATCH',
                        n_1_3,
                        n_2_r_2
                    ) as sender_identifier,
                    decode(
                        upper(l_send_receive_id_level),
                        'BATCH',
                        n_1_4,
                        n_2_r_3
                    ) as receiver_identifier
                from
                        json_table ( l_json_text, '$'
                            columns (
                                case_num path '$.CASE_NUM',
                                c_1_1 path '$.C_1_1',
                                c_1_2 path '$.C_1_2',
                                c_1_3 path '$.C_1_3',
                                l_master_type path '$.MASTER_TYPE',
                                c_1_4 path '$.C_1_4',
                                c_1_5 path '$.C_1_5',
                                c_1_6_1 path '$.C_1_6_1',
                                c_1_7 path '$.C_1_7',
                                c_1_8_1 path '$.C_1_8_1',
                                c_1_8_2 path '$.C_1_8_2',
                                c_1_9_1 path '$.C_1_9_1',
                                c_1_11_1 path '$.C_1_11_1',
                                c_1_11_2 path '$.C_1_11_2',
                                c_3_1 path '$.C_3_1',
                                c_3_2 path '$.C_3_2',
                                c_3_3_1 path '$.C_3_3_1',
                                c_3_3_2 path '$.C_3_3_2',
                                c_3_3_3 path '$.C_3_3_3',
                                c_3_3_4 path '$.C_3_3_4',
                                c_3_3_5 path '$.C_3_3_5',
                                c_3_4_1 path '$.C_3_4_1',
                                c_3_4_2 path '$.C_3_4_2',
                                c_3_4_3 path '$.C_3_4_3',
                                c_3_4_4 path '$.C_3_4_4',
                                c_3_4_5 path '$.C_3_4_5',
                                c_3_4_8 path '$.C_3_4_8',
                                c_3_4_6 path '$.C_3_4_6',
                                c_3_4_7 path '$.C_3_4_7',
                                c_5_2 path '$.C_5_2',
                                c_5_3 path '$.C_5_3',
                                c_5_4 path '$.C_5_4',
                                c_5_4_kr_1 path '$.C_5_4_KR_1',
                                invalid_case path '$.INVALID_CASE',
                                category path '$.CATEGORY',
                  --SENDER_IDENTIFIER        PATH '$.N_2_R.N_2_R_2',
                  --SENDER_IDENTIFIER        PATH '$.N_1_3',             -- HLP-5632 - changed to use batch level from report level as EMA forwards report as is so not reflecting that file came from EMA except at batch level and ACK needs to be send to the batch sender not the report level sender.
                  --RECEIVER_IDENTIFIER      PATH '$.N_2_R.N_2_R_3', 
                  --RECEIVER_IDENTIFIER      PATH '$.N_1_4',             -- HLP-5632 - changed to use batch level from report level as EMA forwards report as is so not reflecting that file came from EMA except at batch level and ACK needs to be send to the batch sender not the report level sender.
                                n_1_3 path '$.N_1_3',
                                n_1_4 path '$.N_1_4',
                                n_2_r_2 path '$.N_2_R.N_2_R_2',
                                n_2_r_3 path '$.N_2_R.N_2_R_3',
                                message_number path '$.N_2_R.N_2_R_1',
                                r2_message_number path '$.N_1_2',
                                batch_number path '$.BATCH_NUMBER',
                                seq_num path '$.SEQ_NUM',
                                source_file path '$.icsrFile.xml_presigned_url',
                                file_name path '$.icsrFile.xml_key',
                                batch_trans_date path '$.N_1_5',
                                message_date path '$.N_2_R.N_2_R_4',
                                ack_permission_hcp path '$.ACKPERMISSIONHCP',   -- HLP-3444: Extension for MHRA (RedAnt)
                                study_id path '$.STUDY_ID',
                                central_receipt_date path '$.CENTRAL_RECEIPT_DATE',   -- HLP-8144 Add central_receipt_date
                                study_center path '$.STUDY_CENTER',
                                study_protocol_num path '$.STUDY_PROTOCOL_NUM',
                                c_1_11_2_local path '$.C_1_11_2_LOCAL',
                                causality_assessment path '$.CAUSALITY_ASSESSMENT',
                                study_type_other_id path '$.STUDY_TYPE_OTHER_ID',
                                safety_received_date path '$.SAFETY_RECEIVED_DATE',
                                dev_adv_event_from_date path '$.DEV_ADV_EVENT_FROM_DATE',
                                dev_adv_event_to_date path '$.DEV_ADV_EVENT_TO_DATE',
                                dev_eudamed_ref_num path '$.DEV_EUDAMED_REF_NUM',
                                dev_fcsa_mfr_internal_num path '$.DEV_FCSA_MFR_INTERNAL_NUM',
                                dev_fsca_incident_ref_num path '$.DEV_FSCA_INCIDENT_REF_NUM',
                                dev_fsca_nca_coordinating path '$.DEV_FSCA_NCA_COORDINATING',
                                dev_mfr_awareness_date path '$.DEV_MFR_AWARENESS_DATE',
                                dev_mfr_ref_num path '$.DEV_MFR_REF_NUM',
                                dev_nca_address path '$.DEV_NCA_ADDRESS',
                                dev_nca_eudamed_num path '$.DEV_NCA_EUDAMED_NUM',
                                dev_nca_name path '$.DEV_NCA_NAME',
                                dev_nca_ref_num path '$.DEV_NCA_REF_NUM',
                                dev_report_date path '$.DEV_REPORT_DATE',
                                dev_report_next_date path '$.DEV_REPORT_NEXT_DATE',
                                dev_report_type path '$.DEV_REPORT_TYPE',
                                dev_subm_required_flag path '$.DEV_SUBM_REQUIRED_FLAG',
                                dev_trend_other_nca_recpt path '$.DEV_TREND_OTHER_NCA_RECPT',
                                c_5_2_local path '$.C_5_2_LOCAL',
                                fda_c_1_7_1 path '$.FDA_C_1_7_1',
                                fda_c_1_12 path '$.FDA_C_1_12',
                                fda_c_5_5a path '$.FDA_C_5_5A',
                                fda_c_5_5b path '$.FDA_C_5_5B',
                                fda_c_5_6_r format json path '$.FDA_C_5_6_R'
                            )
                        )
                    j
            ) loop 
 
 
               /* OBS: We find the organization with E2B identifier matching SENDER IDENTIFIER in the E2B */
                begin
                    select
                        o.orgentities_id   -- If multiple organizations share the same E2B identifier, then we use the latest record 
                    into l_sender
                    from
                             gom_orgentities o
                        join gom_process_master m on m.master_id = o.orgentities_id
                                                     and m.revision = o.revision
                    where
                            e2b_identifier = case_rec.sender_identifier
                        and m.current_revision = 1
                        and nvl(m.master_deactivated, 0) = 0
                    order by
                        m.master_wf_id desc,
                        o.orgentities_id  --Prioritize the entity in the higher wf ID - should be orgentities groups
                    fetch first 1 rows only;

                exception
                    when no_data_found then
                        l_sender_err := 'Unable to find an Organization for the following identifier: '
                                        || case_rec.sender_identifier
                                        || ' Exception: '
                                        || sqlerrm
                                        || chr(13)
                                        || chr(10)
                                        || dbms_utility.format_error_backtrace();
                    when others then
                        l_sender_err := 'Unable to find a unique Organization for the following identifier: '
                                        || case_rec.sender_identifier
                                        || ' Exception: '
                                        || sqlerrm
                                        || chr(13)
                                        || chr(10)
                                        || dbms_utility.format_error_backtrace();
                end; 
 
               /* OBS: We find the organization with E2B identifier matching RECEIVER IDENTIFIER in the E2B */
                begin
                    select
                        min(orgentities_id) -- If multiple organizations share the same E2B identifier, then we use the first record 
                    into l_receiver
                    from
                        gom_orgentities
                    where
                            e2b_identifier = case_rec.receiver_identifier
                        and current_revision = 1;

                exception
                    when no_data_found then
                        l_receiver_err := 'Unable to find an Organization for the following identifier: '
                                          || case_rec.receiver_identifier
                                          || ' Exception: '
                                          || sqlerrm
                                          || chr(13)
                                          || chr(10)
                                          || dbms_utility.format_error_backtrace();
                    when others then
                        l_receiver_err := 'Unable to find a unique Organization for the following identifier: '
                                          || case_rec.receiver_identifier
                                          || ' Exception: '
                                          || sqlerrm
                                          || chr(13)
                                          || chr(10)
                                          || dbms_utility.format_error_backtrace();
                end;        
 
 
            -- ************************** INSERT ONLY **************************
                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'l_dml_type: ' || l_dml_type); 

            -- UPDATE LOGIC:  This block is for insert only
                if upper(l_dml_type) <> 'UPDATE' then 
            
 
               ----------------------------------------    
               -- Branch to e-cig workflow / def. med. if the identifier is in the right format 
               ----------------------------------------

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', ' Is wf_task_id populated: '
                                                            || l_wf_task_id
                                                            || ' Master_id: '
                                                            || l_new_master_id); 
 
               -- Get target workflow from system switch 
                    if l_wf_task_id is null then
                        begin
                            select
                                lv_charval2
                            into l_wf_task_id
                            from
                                gom_lv
                            where
                                    lv_refid = 45
                                and upper(lv_charval1) = upper('Medicine Intake workflow routing')
                                and ( instr(case_rec.c_1_1, lv_charval3) > 0
                                      or instr(case_rec.c_1_8_1, lv_charval3) > 0 );

                        exception
                            when others then
                                l_wf_task_id := l_default_wf_id;
                                log_warn('GOM_E2BR3_ICSR_DATA_INSERT', 'No Workflow Task ID was found in Config, for Medicine Intake workflow routing, C_1_1='
                                                                       || case_rec.c_1_1
                                                                       || ', C_1_8_1='
                                                                       || case_rec.c_1_8_1);

                        end;

                    end if;
 
               -- Get DEFAULT target workflow from system switch 
                    if l_wf_task_id is null then
                        begin
                            select
                                lv_charval2
                            into l_wf_task_id
                            from
                                gom_lv
                            where
                                    lv_refid = 45
                                and upper(lv_charval1) = upper('Medicine Intake workflow routing')
                                and upper(lv_charval3) = 'DEFAULT';

                            log_info('GOM_E2BR3_ICSR_DATA_INSERT',
                                     'Default Workflow Task ID: '
                                     || to_char(l_wf_task_id)
                                     || ' used.');
                        exception
                            when others then
                                l_wf_task_id := l_default_wf_id;
                                log_warn('GOM_E2BR3_ICSR_DATA_INSERT', 'No Workflow Task ID was found in Config, for Medicine Intake workflow routing DEFAULT'
                                );
                        end;
                    end if;
 
               -- Get Workflow ID
                    begin
                        select
                            wf_id
                        into l_wf_id
                        from
                            gom_wf_tasks
                        where
                            wf_task_id = l_wf_task_id;

                    exception
                        when others then
                            l_wf_id := null;
                            log_warn('GOM_E2BR3_ICSR_DATA_INSERT',
                                     'No Workflow ID was found for Task ID: ' || to_char(l_wf_task_id));
                    end;
            
 
               -- If record type is not provided directly (in JSON element MASTER_TYPE) then Get target type from:
               -- 1. c.3.1 Sender type code list mapping
               -- 2. If not available, then use legacy system switch (System configuration) 

                    begin
                        select
                            type_id
                        into l_type_id
                        from
                            view_master_types
                        where
                                upper(type) = upper(l_master_type)
                            and wf_id = l_wf_id;

                    exception
                        when others then
                            l_type_id := null;
                    end;

                    if l_type_id is null then
                        begin -- Mapping via c.1.3 Type of Report
                            select
                                t.type_id
                            into l_type_id
                            from
                                     view_master_types t
                                join gom_lv l on l.lv_numval1 = case_rec.c_1_3    -- Type of Report
                                                 and lv_refid = 500 -- Type of Report
                                                 and upper(t.type) = upper(l.lv_charval1)
                            where
                                t.wf_id = l_wf_id;

                        exception
                            when others then
                                l_type_id := null;
                        end;
                    end if;

                    if l_type_id is null then
                        begin -- Mapping via c.3.1 Sender type code list
                            select
                                t.type id
                            into l_type_id
                            from
                                     view_master_types t
                                join gom_lv l on l.lv_numval1 = case_rec.c_3_1   -- Sender type
                                                 and lv_refid = 505 -- Sender type
                                                 and upper(t.type) = upper(l.lv_charval2)
                            where
                                t.wf_id = l_wf_id;

                        exception
                            when others then
                                l_type_id := null;
                        end;
                    end if;

                    if l_type_id is null then -- Mapping via system switch (legacy/backwards comp. mapping logic)
                        begin
                            select
                                lv_charval2
                            into l_type_id
                            from
                                gom_lv
                            where
                                    lv_refid = 45
                                and upper(lv_charval1) = upper('Medicine Intake type mapping')
                                and ( instr(case_rec.c_1_1, lv_charval3) > 0 ); -- Check type mapping against c.1.1 (c.1.8.1 not relevant as it is not always representing the actual sender) 
                        exception
                            when others then
                                l_type_id := l_default_type_id;
                                log_warn('GOM_E2BR3_ICSR_DATA_INSERT', 'No Type ID was found in Config, for Medicine Intake type mapping, C_1_1='
                                                                       || case_rec.c_1_1
                                                                       || ', C_1_8_1='
                                                                       || case_rec.c_1_8_1);

                        end;
                    end if;

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'l_wf_id: ' || to_char(l_wf_id)); 

               -- Get wf_title_overwrite_tag of workflow defined (HLP-6030)
                    if l_wf_id is not null then
                        begin
                            select
                                wf_title_overwrite_tag
                            into l_wf_title_overwrite_tag
                            from
                                gom_wf
                            where
                                wf_id = l_wf_id;

                        exception
                            when others then
                                l_wf_title_overwrite_tag := null;
                                log_warn('GOM_E2BR3_ICSR_DATA_INSERT',
                                         'No Workflow title overwrite tag was found for Workflow ID: ' || to_char(l_wf_id));
                        end;
                    else
                        l_wf_title_overwrite_tag := null;
                    end if;

               -- calculate master_title  HLP-6030
                    if l_wf_title_overwrite_tag is null
                       or gom_get_common_profile_value('Medicine Intake', 'Always override title') = 1 then
                        l_master_title := substr(l_record_prefix
                                                 || ' '
                                                 || nvl(case_rec.c_1_1, case_rec.case_num),
                                                 1,
                                                 255);
                    else
                        l_master_title := null;
                    end if;

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start import of ICSR data..');
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'l_wf_id : '
                                                            || l_wf_id
                                                            || 'l_type_id : '
                                                            || l_type_id
                                                            || 'l_wf_task_id : '
                                                            || l_wf_task_id
                                                            || 'l_title : '
                                                            || l_master_title
                                                            || 'master_id : '
                                                            || l_new_master_id);

                    if l_receiver is null then
                        l_receiver := to_number ( gom_get_common_profile_value('Medicine intake', 'Default organization ID') );  -- Added By Aseem due to multi architecture issue.	PSP: 2024-05-27 Renamed switch to make it generic and not Argus specific.
                    end if;

                    gom_create_new_record(
                        p_parent_id      => null,
                        p_wf_coreprocess => 1,
                        p_org_dest_id    => l_sender,
                        p_orgentity_id   => l_receiver,
                        p_territory_id   => null,
                        p_product_id     => null,
                        p_title          => l_master_title,
                        p_wf_id          => l_wf_id,
                        p_description    => null,
                        p_type           => l_type_id,
                        p_comments       => null,
                        p_new_record     => l_new_master_id,   -- OUT parameter!  This overwrites l_new_master_id, which was set to p_master_id
                        p_schedule       => 0,
                        p_source_id      => case_rec.case_num,
                        p_wf_task_id     => null -- We do not schedule - that is done by the caller proc.
                    );
 
               -- DL: Revision was not set!
                    l_revision := 1;
               --p_new_revision := l_new_revision;

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'GOM_CREATE_NEW_RECORD returned new l_new_master_id=' || to_char(l_new_master_id));
                    p_new_master_id := l_new_master_id;
 
               -- Add original file name as keyword
                    if case_rec.file_name is not null then
                        gom_add_keywords(
                            p_master_id => l_new_master_id,
                            p_keyword   => case_rec.file_name,
                            p_context   => 'Original filename',
                            p_update    => 1
                        );
                    end if;
 
               -- Add original file name as keyword
                    if case_rec.sender_identifier is not null then
                        gom_add_keywords(
                            p_master_id => l_new_master_id,
                            p_keyword   => case_rec.sender_identifier,
                            p_context   => 'Sender identifier',
                            p_update    => 1
                        );
                    end if;
 
               -- Transmission / message dates added as keyword for uniform handling accross report types
                    begin
                        l_transmissiondate := to_char(to_date(case_rec.message_date, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY HH24:MI:SS');
                    exception
                        when others then
                            l_transmissiondate := case_rec.message_date;
                    end;

                    gom_add_keywords(
                        p_master_id => l_new_master_id,
                        p_keyword   => l_transmissiondate,
                        p_context   => 'Transmission date',
                        p_update    => 1
                    );
 
               -- Report type
                    begin
                        select
                            lv_charval1
                        into l_report_type
                        from
                            gom_lv
                        where
                                lv_refid = 500
                            and lv_numval1 = case_rec.c_1_3;

                        gom_add_keywords(
                            p_master_id => l_new_master_id,
                            p_keyword   => l_report_type,
                            p_context   => 'Report type',
                            p_update    => 1
                        );

                    exception
                        when others then
                            l_report_type := null;
                    end;

                    v_new_icsr_id := gom_e2br3_c_seq.nextval; -- DL: Added missing ICSR ID 
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start import of ICSR C-block..');
                end if;   -- Insert new only
 
            -- ************************** INSERT OR UPDATE **************************
            --<<UPDATE_BLOCK>> 
 
            -- Numbers:
            -- ID, MASTER_ID, REVISION, SEQ_NUM, ACKPERMISSIONHCP, CATEGORY, C_1_11_1, C_1_3, C_1_8_2, C_3_1, C_3_1_KR_1, C_5_4, INVALID_CASE
                delete from gom_e2br3_c
                where
                        master_id = l_new_master_id
                    and revision = l_revision; --Needs to be cleared if the user already opened the form
                v_new_icsr_id := gom_e2br3_c_seq.nextval; -- DL: Added missing ICSR ID 

                begin
                    select
                        case
                            when l_preservetimestamps = 'No' then
                                current_timestamp
                            when ( length(case_rec.c_1_2) = 22
                                   or instr(case_rec.c_1_2, ' ') = 0 ) then
                                to_timestamp_tz(case_rec.c_1_2, 'YYYYMMDDHH24MISSTZHTZM')
                            when length(case_rec.c_1_2) = 14 then
                                to_timestamp(case_rec.c_1_2, 'YYYYMMDDHH24MISS')
                            when length(case_rec.c_1_2) = 16 then
                                to_timestamp(substr(case_rec.c_1_2, 1, 14),
                                             'YYYYMMDDHH24MISS')
                            when length(case_rec.c_1_2) = 19 then
                                to_timestamp(case_rec.c_1_2, 'YYYY-MM-DD HH24:MI:SS')
                            else
                                current_timestamp
                        end
                    into l_c_1_2
                    from
                        dual;

                exception
                    when others then
                        l_c_1_2 := null;
                end;

                begin
                    select
                        case
                            when l_preservetimestamps = 'No'                then
                                current_timestamp
                            when ( length(case_rec.safety_received_date) = 22
                                   or instr(case_rec.safety_received_date, ' ') = 0 ) then
                                to_timestamp_tz(case_rec.safety_received_date, 'YYYYMMDDHH24MISSTZHTZM')
                            when length(case_rec.safety_received_date) = 14 then
                                to_timestamp(case_rec.safety_received_date, 'YYYYMMDDHH24MISS')
                            when length(case_rec.safety_received_date) = 16 then
                                to_timestamp(substr(case_rec.safety_received_date, 1, 14),
                                             'YYYYMMDDHH24MISS')
                            when length(case_rec.safety_received_date) = 19 then
                                to_timestamp(case_rec.safety_received_date, 'YYYY-MM-DD HH24:MI:SS')
                            else
                                current_timestamp
                        end
                    into l_safety_received_date
                    from
                        dual;

                exception
                    when others then
                        l_safety_received_date := null;
                end;

                insert into gom_e2br3_c (
                    id,
                    master_id,
                    revision,
                    c_1_1,
                    c_1_2,
                    c_1_2_raw,
                    batch_number,
                    batch_date,    --HLP-12533
                    message_number,
                    sender_identifier,
                    last_modified_date,
                    study_center,
                    study_protocol_num,
                    causality_assessment,
                    study_type_other_id,
                    safety_received_date,
                    dev_eudamed_ref_num,
                    dev_fcsa_mfr_internal_num,
                    dev_fsca_incident_ref_num,
                    dev_fsca_nca_coordinating,
                    dev_mfr_ref_num,
                    dev_nca_address,
                    dev_nca_eudamed_num,
                    dev_nca_name,
                    dev_nca_ref_num,
                    dev_report_type,
                    dev_subm_required_flag,
                    dev_trend_other_nca_recpt,
                    c_5_2_local,
                    c_1_11_2_local,
                    fda_c_1_7_1,
                    fda_c_1_12,
                    fda_c_5_5a,
                    fda_c_5_5b,
                    fda_c_5_6_r
                ) values ( v_new_icsr_id,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_1_1,
                           l_c_1_2,
                           case_rec.c_1_2,
                           case_rec.batch_number,
                           case_rec.batch_trans_date,    --HLP-12533
                           nvl(case_rec.message_number, case_rec.r2_message_number),
                           case_rec.sender_identifier,
                           current_timestamp,
                           case_rec.study_center,
                           case_rec.study_protocol_num,
                           case_rec.causality_assessment,
                           case_rec.study_type_other_id,
                           l_safety_received_date,
                           case_rec.dev_eudamed_ref_num,
                           case_rec.dev_fcsa_mfr_internal_num,
                           case_rec.dev_fsca_incident_ref_num,
                           case_rec.dev_fsca_nca_coordinating,
                           case_rec.dev_mfr_ref_num,
                           case_rec.dev_nca_address,
                           case_rec.dev_nca_eudamed_num,
                           case_rec.dev_nca_name,
                           case_rec.dev_nca_ref_num,
                           case_rec.dev_report_type,
                           case_rec.dev_subm_required_flag,
                           case_rec.dev_trend_other_nca_recpt,
                           case_rec.c_5_2_local,
                           case_rec.c_1_11_2_local,
                           case_rec.fda_c_1_7_1,
                           case_rec.fda_c_1_12,
                           case_rec.fda_c_5_5a,
                           case_rec.fda_c_5_5b,
                           trim(replace(
                               rtrim(
                                   ltrim(case_rec.fda_c_5_6_r, '["'),
                                   '"]'
                               ),
                               '","',
                               ':'
                           )) ); 
 
            -- Validate individual numeric values for datatype
                begin
                    begin
                        if length(case_rec.c_1_3) > 2 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large c_1_3: '
                                           || case_rec.c_1_3;

                            case_rec.c_1_3 := null;
                        else
                            case_rec.c_1_3 := to_number ( case_rec.c_1_3 );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value c_1_3: '
                                           || case_rec.c_1_3;

                            case_rec.c_1_3 := null;
                    end;

                    begin
                        if length(case_rec.c_1_8_2) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large C_1_8_2: '
                                           || case_rec.c_1_8_2;

                            case_rec.c_1_8_2 := null;
                        else
                            case_rec.c_1_8_2 := to_number ( case_rec.c_1_8_2 );
                        end if;

                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value C_1_8_2: '
                                           || case_rec.c_1_8_2;

                            case_rec.c_1_8_2 := null;
                    end;

                    begin
                        if length(case_rec.c_1_11_1) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large C_1_11_1: '
                                           || case_rec.c_1_11_1;

                            case_rec.c_1_11_1 := null;
                        else
                            case_rec.c_1_11_1 := to_number ( case_rec.c_1_11_1 );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value C_1_11_1: '
                                           || case_rec.c_1_11_1;

                            case_rec.c_1_11_1 := null;
                    end;

                    begin
                        if length(case_rec.c_3_1) > 1 then
                            errorstring := errorstring
                                           || 'Value too large C_3_1: '
                                           || case_rec.c_3_1;
                            case_rec.c_3_1 := null;
                        else
                            case_rec.c_3_1 := to_number ( case_rec.c_3_1 );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || 'Invalid numeric value C_3_1: '
                                           || case_rec.c_3_1;
                            case_rec.c_3_1 := null;
                    end;

                    begin
                        if length(case_rec.c_5_4) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large C_5_4: '
                                           || case_rec.c_5_4;

                            case_rec.c_5_4 := null;
                        else
                            case_rec.c_5_4 := to_number ( case_rec.c_5_4 );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value C_5_4: '
                                           || case_rec.c_5_4;

                            case_rec.c_5_4 := null;
                    end;

                    begin
                        if length(case_rec.invalid_case) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large INVALID_CASE: '
                                           || case_rec.invalid_case;

                            case_rec.invalid_case := null;
                        else
                            case_rec.invalid_case := to_number ( case_rec.invalid_case );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value INVALID_CASE: '
                                           || case_rec.invalid_case;

                            case_rec.invalid_case := null;
                    end;

                    begin
                        if length(case_rec.category) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large CATEGORY: '
                                           || case_rec.category;

                            case_rec.category := null;
                        else
                            case_rec.category := to_number ( case_rec.category );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value CATEGORY: '
                                           || case_rec.category;

                            case_rec.category := null;
                    end;

                    begin
                        case_rec.seq_num := to_number ( case_rec.seq_num );
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value SEQ_NUM: '
                                           || case_rec.seq_num;

                            case_rec.seq_num := null;
                    end;

                    begin
                        if length(case_rec.ack_permission_hcp) > 1 then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Value too large ACK_PERMISSION_HCP: '
                                           || case_rec.ack_permission_hcp;

                        else
                            case_rec.ack_permission_hcp := to_number ( case_rec.ack_permission_hcp );
                        end if;
                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid numeric value ACK_PERMISSION_HCP: '
                                           || case_rec.ack_permission_hcp;

                            case_rec.ack_permission_hcp := null;
                    end;

                end;

                begin
                    l_lcrd := length(case_rec.central_receipt_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_central_receipt_date := to_date ( case_rec.central_receipt_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_central_receipt_date := to_date ( case_rec.central_receipt_date, 'YYYYMMDD' );
                        else
                            case_rec.central_receipt_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for CENTRAL_RECEIPT_DATE: '
                                           || case_rec.central_receipt_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value CENTRAL_RECEIPT_DATE: '
                                       || case_rec.central_receipt_date;

                        case_rec.central_receipt_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_adv_event_from_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_adv_event_from_date := to_date ( case_rec.dev_adv_event_from_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_adv_event_from_date := to_date ( case_rec.dev_adv_event_from_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_adv_event_from_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_ADV_EVENT_FROM_DATE: '
                                           || case_rec.dev_adv_event_from_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_adv_event_from_date;

                        case_rec.dev_adv_event_from_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_adv_event_to_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_adv_event_to_date := to_date ( case_rec.dev_adv_event_to_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_adv_event_to_date := to_date ( case_rec.dev_adv_event_to_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_adv_event_to_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_ADV_EVENT_TO_DATE: '
                                           || case_rec.dev_adv_event_to_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_adv_event_to_date;

                        case_rec.dev_adv_event_to_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_mfr_awareness_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_mfr_awareness_date := to_date ( case_rec.dev_mfr_awareness_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_mfr_awareness_date := to_date ( case_rec.dev_mfr_awareness_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_mfr_awareness_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_MFR_AWARENESS_DATE: '
                                           || case_rec.dev_mfr_awareness_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_mfr_awareness_date;

                        case_rec.dev_mfr_awareness_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_report_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_report_date := to_date ( case_rec.dev_report_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_report_date := to_date ( case_rec.dev_report_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_report_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_DATE: '
                                           || case_rec.dev_report_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_report_date;

                        case_rec.dev_report_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_report_next_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_report_next_date := to_date ( case_rec.dev_report_next_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_report_next_date := to_date ( case_rec.dev_report_next_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_report_next_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.dev_report_next_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_report_next_date;

                        case_rec.dev_report_next_date := null;
                end;

                if case_rec.fda_c_5_5a is not null then
                    insert into gom_e2br3_c_5_1_r (
                        id,
                        master_id,
                        revision,
                        c_5_1_r_1,
                        c_5_1_r_3,
                        last_modified_date
                    ) values ( gom_e2br3_c_5_1_r_seq.nextval,
                               l_new_master_id,
                               l_revision,
                               case_rec.fda_c_5_5a,
                               10,
                               current_timestamp );

                end if;

                if case_rec.fda_c_5_5b is not null then
                    insert into gom_e2br3_c_5_1_r (
                        id,
                        master_id,
                        revision,
                        c_5_1_r_1,
                        c_5_1_r_3,
                        last_modified_date
                    ) values ( gom_e2br3_c_5_1_r_seq.nextval,
                               l_new_master_id,
                               l_revision,
                               case_rec.fda_c_5_5b,
                               11,
                               current_timestamp );

                end if;

                if case_rec.fda_c_5_6_r is not null then
                    insert into gom_e2br3_c_5_1_r (
                        id,
                        master_id,
                        revision,
                        c_5_1_r_1,
                        c_5_1_r_3,
                        last_modified_date
                    ) values ( gom_e2br3_c_5_1_r_seq.nextval,
                               l_new_master_id,
                               l_revision,
                               trim(replace(
                                   rtrim(
                                       ltrim(case_rec.fda_c_5_6_r, '["'),
                                       '"]'
                                   ),
                                   '","',
                                   ':'
                               )),
                               12,
                               current_timestamp );

                end if;

                update gom_e2br3_c tgt
                set
                    seq_num = case_rec.seq_num,
                    c_1_3 = case_rec.c_1_3,
                    c_1_4 =
                        case
                            when l_preservetimestamps = 'Yes' then
                                case_rec.c_1_4
                            else
                                to_char(current_date, 'YYYYMMDD')
                        end,
                    c_1_5 =
                        case
                            when l_preservetimestamps = 'Yes' then
                                case_rec.c_1_5
                            else
                                to_char(current_date, 'YYYYMMDD')
                        end,
                    c_1_6_1 = case_rec.c_1_6_1,
                    c_1_7 = case_rec.c_1_7,
                    c_1_8_1 = case_rec.c_1_8_1,
                    c_1_8_2 = case_rec.c_1_8_2,
                    c_1_9_1 = case_rec.c_1_9_1,   -- Not to be confused with the repeatable c_1_9_1 block 
                    c_1_11_1 = case_rec.c_1_11_1,
                    c_1_11_2 = case_rec.c_1_11_2,
                    c_5_2 = case_rec.c_5_2,
                    c_5_3 = case_rec.c_5_3,
                    c_5_4 = case_rec.c_5_4,
                    c_5_4_kr_1 = case_rec.c_5_4_kr_1,
                    c_3_1 = case_rec.c_3_1,
                    c_3_2 = case_rec.c_3_2,
                    c_3_3_1 = case_rec.c_3_3_1,
                    c_3_3_2 = case_rec.c_3_3_2,
                    c_3_3_3 = case_rec.c_3_3_3,
                    c_3_3_4 = case_rec.c_3_3_4,
                    c_3_3_5 = case_rec.c_3_3_5,
                    c_3_4_1 = case_rec.c_3_4_1,
                    c_3_4_2 = case_rec.c_3_4_2,
                    c_3_4_3 = case_rec.c_3_4_3,
                    c_3_4_4 = case_rec.c_3_4_4,
                    c_3_4_5 = case_rec.c_3_4_5,
                    c_3_4_6 = case_rec.c_3_4_6,
                    c_3_4_7 = case_rec.c_3_4_7,
                    c_3_4_8 = case_rec.c_3_4_8,
                    invalid_case = case_rec.invalid_case,
                    category = case_rec.category,
                    sender_identifier = case_rec.sender_identifier,
                    receiver_identifier = case_rec.receiver_identifier,
                    ackpermissionhcp = case_rec.ack_permission_hcp,   -- HLP-3444: Extension for MHRA (RedAnt)
                    study_id = case_rec.study_id, -- HLP-7301
                    central_receipt_date = l_central_receipt_date,  -- HLP-8144
                    dev_adv_event_from_date = l_adv_event_from_date,
                    dev_adv_event_to_date = l_adv_event_to_date,
                    dev_mfr_awareness_date = l_mfr_awareness_date,
                    dev_report_date = l_report_date,
                    dev_report_next_date = l_report_next_date
                where
                        master_id = l_new_master_id
                    and revision = l_revision;
 
            -- Download original source file and upload to HALO 
                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start download of source document.. case:  ' || l_new_master_id);
                begin
                    l_source_file_url := case_rec.source_file;
                    l_c_1_1 := case_rec.c_1_1;
                    if l_source_file_url is not null then
                        begin
                            l_source_file_blob := gom_download_url_object_blob(p_object_url => l_source_file_url);
                        exception
                            when others then
                                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                          'Failed to download source file ('
                                          || l_source_file_url
                                          || ') for Case ID: '
                                          || l_new_master_id
                                          || '. Exception: '
                                          || sqlerrm
                                          || chr(13)
                                          || chr(10)
                                          || dbms_utility.format_error_backtrace());
                        end;

                        if l_source_file_blob is not null then
                            gom_add_attachment(
                                p_master_id            => l_new_master_id,
                                p_revision             => l_revision,
                                p_object_store_ref_key => l_s3folder
                                                          || '/'
                                                          || get_unique_key(l_new_master_id)
                                                          || '/'
                                                          || replace(
                                    nvl(l_c_1_1, l_new_master_id),
                                    '/',
                                    '_'
                                )
                                                          || '.XML',
                                p_filename             => nvl(l_c_1_1, l_new_master_id)
                                              || '.XML',
                                p_title                => nvl(l_c_1_1, l_new_master_id)
                                           || '.XML',
                                p_description          => get_mimetype(nvl(l_c_1_1, l_new_master_id) || '.XML'),
                                p_author               => '',
                                p_comments             => 'Source file',
                                p_related_narrative    => '',
                                p_blob                 => l_source_file_blob,
                                p_id                   => l_id
                            );

                        end if;

                    end if;

                exception
                    when others then
                        log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Failed to upload source file for Case ID: '
                                  || l_new_master_id
                                  || '. Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());
                end;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || 'Import error in case info block - R3 C '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start C-block custom tag import..'); 
 
      -------------------------------------------------------------------------------- 
      -- DL: Process Custom Fields section as key/value pairs 
        declare
            v_obj_json     json_object_t;
            v_col_obj_keys json_key_list;
            v_key          varchar2(4000 char);
            v_value        varchar2(4000 char);
        begin
            v_obj_json := json_object_t(l_json_text);
            if v_obj_json is not null then
                v_obj_json := v_obj_json.get_object('CUSTOM');
                if v_obj_json is not null then
                    v_col_obj_keys := v_obj_json.get_keys();
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'Start C-block custom tag import, Processing '
                              || to_char(v_col_obj_keys.count)
                              || ' custom keys in collection...');
                    for i in 1..v_col_obj_keys.count loop
                        v_key := trim(v_col_obj_keys(i));
                        v_value := trim(v_obj_json.get_string(v_col_obj_keys(i)));
                  --HALO_DB_LOGGER.WRITE_LOG ('ICSR', 'HALO', NULL, 'ICSR_IMPORT_XML', 1, 'Processing Key: ' || v_key || ', Value: ' || v_value || '...');
                        if
                            ( v_key is not null )
                            and ( v_value is not null )
                        then
                            insert into gom_master_metadata (
                                id,
                                master_id,
                                master_revision,
                                dataelement_name,
                                dataelement_value,
                                dataelement_id,
                                score_type,
                                score,
                                create_time
                            ) values ( gom_master_metadata_seq.nextval,
                                       l_new_master_id,
                                       l_revision,
                                       v_key,
                                       to_clob(v_value),
                                       null,
                                       4,
                                       1,
                                       current_timestamp );   -- HLP-4184: Changed to score type from 3(AI type) to 4.
                        end if;

                    end loop;

                else
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start C-block custom tag import, Skipping processing - custom keys block not found!   (This is normal if the case does not have custom key/value pairs)'
                    );
                end if;

            else
                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start C-block custom tag import, Skipping processing - custom keys block not found!   (This is normal if the case does not have custom key/value pairs)'
                );
            end if;

        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || 'Import error in case info block - R3 C '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start aws generated uuid addition..');
   --PG: Add uuid to database for end to end traceability and request acknowledgement
        declare
            v_c_1_1 varchar2(100);
            v_c_1_2 varchar2(100);
            v_uuid  varchar2(200);
        begin
            select
                uuid,
                c_1_1,
                c_1_2
            into
                v_uuid,
                v_c_1_1,
                v_c_1_2
            from
                json_table ( l_json_text, '$[*]'
                    columns (
                        uuid path '$.icsrFile.uuid',
                        c_1_1 path '$.C_1_1',
                        c_1_2 path '$.C_2_2'
                    )
                );

            if v_uuid is not null then
                insert into gom_master_metadata (
                    id,
                    master_id,
                    master_revision,
                    dataelement_name,
                    dataelement_value,
                    dataelement_id,
                    score_type,
                    score,
                    create_time
                ) values ( gom_master_metadata_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           'uuid',
                           to_clob(v_uuid),
                           null,
                           4,
                           1,
                           current_timestamp );   -- HLP-4184: Changed to score type from 3(AI type) to 4.
            else
                v_uuid := v_c_1_1
                          || '_'
                          ||
                    case
                        when ( length(v_c_1_2) = 22
                               or instr(v_c_1_2, ' ') = 0 ) then
                            to_timestamp_tz(v_c_1_2, 'YYYYMMDDHH24MISSTZHTZM')
                        when length(v_c_1_2) = 19 then
                            to_timestamp(v_c_1_2, 'YYYY-MM-DD HH24:MI:SS')
                    end;

                insert into gom_master_metadata (
                    id,
                    master_id,
                    master_revision,
                    dataelement_name,
                    dataelement_value,
                    dataelement_id,
                    score_type,
                    score,
                    create_time
                ) values ( gom_master_metadata_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           'uuid',
                           to_clob(v_uuid),
                           null,
                           4,
                           1,
                           current_timestamp );   -- HLP-4184: Changed to score type from 3(AI type) to 4.
            end if;

        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' error while adding generated uuid '
                               || substr(sqlerrm, 1, 1000);

                halo_db_logger.write_log('ICSR',
                                         'HALO',
                                         null,
                                         'ICSR_IMPORT_XML adding generated uuid',
                                         4,
                                         'Case ID: '
                                         || l_new_master_id
                                         || '. '
                                         || errorstring
                                         || ' Exception: '
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace());

        end;
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start CASE_REF_C_1_9-block tag import..');
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.CASE_REF_C_1_9[*]'
                        columns (
                            c_1_9_1_r_1 path '$.C_1_9_1_R_1',
                            c_1_9_1_r_2 path '$.C_1_9_1_R_2'
                        )
                    )
            ) loop
                insert into gom_e2br3_c_1_9_1_r (
                    id,
                    master_id,
                    revision,
                    c_1_9_1_r_1,
                    c_1_9_1_r_2,
                    last_modified_date
                ) values ( gom_e2br3_c_1_9_1_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_1_9_1_r_1,
                           case_rec.c_1_9_1_r_2,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Source(s) of the case identifier block - R3 C.1.9.1.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start LINKED_REP_INFO_C_1_10-block tag import..');
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.LINKED_REP_INFO_C_1_10[*]'
                        columns (
                            c_1_10_r path '$.C_1_10_R'
                        )
                    )
            ) loop
                insert into gom_e2br3_c_1_10_r (
                    id,
                    master_id,
                    revision,
                    c_1_10_r,
                    last_modified_date
                ) values ( gom_e2br3_c_1_10_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_1_10_r,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Identification number of the report which is linked to this report block - R3 C.1.10.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start LITERATURE_INFO_C_4_R-block tag import..');
        begin
            for case_rec in (
                select
                    c_4_r_1,
                    c_4_r_2,
                    regexp_replace(c_4_r_2_file_name, '[*/:<>?\|]', '_') c_4_r_2_file_name,
                    c_4_r_2_media_type
                from
                    json_table ( l_json_text, '$.LITERATURE_INFO_C_4_R[*]'
                        columns (
                            c_4_r_1 path '$.C_4_R_1',
                            c_4_r_2 clob path '$.C_4_R_2',   -- DL: CLOB vs. BLOB in DB 
                            c_4_r_2_file_name path '$.C_4_R_2_FILE_NAME',
                            c_4_r_2_media_type path '$.C_4_R_2_MEDIA_TYPE'
                        )
                    )
            ) loop                                                         
        -- NVS-1382/HLP-9835
                if
                    case_rec.c_4_r_1 is not null
                    and nvl(l_literature_references_ind, 0) != 1
                then
                    l_literature_references_ind := 1;
                end if;
        -- End of NVS-1382/HLP-9835

                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Adding attachment '
                                                        || case_rec.c_4_r_1
                                                        || '. Case ID: '
                                                        || l_new_master_id
                                                        || '. ');

                insert into gom_e2br3_c_4_r (
                    id,
                    master_id,
                    revision,
                    c_4_r_1,
                    c_4_r_2_file_name,
                    c_4_r_2_media_type,
                    last_modified_date
                ) values ( gom_e2br3_c_4_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_4_r_1,
                           case_rec.c_4_r_2_file_name,
                           case_rec.c_4_r_2_media_type,
                           current_timestamp );
         -- Convert mimetype (if already valid mime-type default to the provided value)   
                begin
                    select
                        nvl(m.mimetype, case_rec.c_4_r_2_media_type)
                    into l_mimetype
                    from
                        dual
                        left join (
                            select
                                lv_charval3 mimetype
                            from
                                gom_lv
                            where
                                    lv_charval1 = case_rec.c_4_r_2_media_type
                                and lv_refid = 1001
                        ) m on 1 = 1;

                exception
                    when others then
                        l_mimetype := case_rec.c_4_r_2_media_type;
                end;

                gom_add_attachment(
                    p_master_id            => l_new_master_id,
                    p_revision             => l_revision,
                    p_object_store_ref_key =>
                                            case
                                                when case_rec.c_4_r_2_file_name is not null then
                                                    l_s3folder
                                                    || '/'
                                                    || get_unique_key(l_new_master_id)
                                                    || '/'
                                                    || case_rec.c_4_r_2_file_name
                                                else
                                                    null
                                            end,
                    p_filename             => case_rec.c_4_r_2_file_name,
                    p_title                => substr(case_rec.c_4_r_1, 1, 500),
                    p_description          => l_mimetype,
                    p_author               => '',
                    p_comments             => 1,          /* Literature doc. type */
                    p_related_narrative    => '',
                    p_blob                 =>
                            case
                                when case_rec.c_4_r_2 is not null then
                                    apex_web_service.clobbase642blob(case_rec.c_4_r_2)
                                else
                                    null
                            end,
                    p_id                   => l_id
                ); 
 
         -- Send back a presigned URL to the caller if no binary file was provided 
                if
                    case_rec.c_4_r_2 is null
                    and case_rec.c_4_r_2_file_name is not null
                then
                    dbms_lob.append(l_presigned_url_list,
                                    l_presigned_separator
                                    || gom_s3_presigned_url(
                               p_object       => l_s3folder
                                           || '/'
                                           || get_unique_key(l_new_master_id, l_revision)
                                           || '/'
                                           || case_rec.c_4_r_2_file_name,
                               p_strip_quotes => 1,
                               p_type         => 'POST'
                           ));

                    dbms_lob.append(l_presigned_filename_list, l_presigned_separator || case_rec.c_4_r_2_file_name);
                    l_presigned_separator := ', '; -- Separate with ', ' after first occurence 
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'LITERATURE_INFO_C_4_R: Appended item to presigned_url_list.');
                end if;

            end loop; 
 
      -- NVS-1382/HLP-9835
            log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                      'l_literature_references_ind: ' || to_char(l_literature_references_ind));
            if
                l_literature_references_ind = 1
                and nvl(
                    halo.gom_get_common_profile_value(
                        parameter => 'Master Type and C.1.3 auto-populating for C.4.R.1 in XML file',
                        key       => 'Automatically populate fields'
                    ),
                    0
                ) = 1
            then
                begin
              -- Update MASTER_TYPE to 'Literature Case' if there were literature references 
                    if l_wf_id is not null then
                        log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Start on setting default Master Type... WF ID: ' || to_char(l_wf_id));
                    else
                        log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'l_wf_id is null, starting to fetch MASTER WF ID for MASTER_ID: '
                                  || to_char(l_new_master_id)
                                  || ', REVISION: '
                                  || to_char(l_revision));

                        begin
                            select
                                master_wf_id
                            into l_master_wf_id
                            from
                                gom_process_master
                            where
                                    master_id = l_new_master_id
                                and revision = l_revision;

                        exception
                            when others then
                                errorstring := errorstring
                                               || chr(10)
                                               || substr(sqlerrm, 1, 1000);

                                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                          'Case ID: '
                                          || l_new_master_id
                                          || '. '
                                          || errorstring
                                          || ' Exception: '
                                          || sqlerrm
                                          || chr(13)
                                          || chr(10)
                                          || dbms_utility.format_error_backtrace());

                                l_master_wf_id := null;
                        end;

                        log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Start on setting default Master Type... MASTER WF ID: ' || to_char(l_master_wf_id));
                    end if;

                    select
                        lv_numval1
                    into l_master_type
                    from
                        gom_lv
                    where
                            lv_refid = 10
                        and lv_numval2 = nvl(l_wf_id, l_master_wf_id)
                        and lv_charval1 = 'Literature Case';

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'New Master Type selected : ' || l_master_type);
                    update gom_process_master
                    set
                        master_type = l_master_type
                    where
                            master_id = l_new_master_id
                        and revision = l_revision
                        and ( master_type is null
                              or ( master_type is not null
                                   and master_type != l_master_type ) );

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'New Master Type updated. Update rowcount : ' || to_char(sql%rowcount));
                exception
                    when others then
                        errorstring := errorstring
                                       || chr(10)
                                       || substr(sqlerrm, 1, 1000);

                        log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Case ID: '
                                  || l_new_master_id
                                  || '. '
                                  || errorstring
                                  || ' Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                        l_master_type := null;
                end;

                begin
              -- Update C_1_3 to 'Spontaneous Report' if there were literature references 
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start on setting default C_1_3...');
                    select
                        lv_numval1
                    into l_c_1_3
                    from
                        gom_lv
                    where
                            lv_refid = 500
                        and lv_charval1 = 'Spontaneous Report';

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'New C_1_3 selected : ' || to_char(l_c_1_3));
                    update gom_e2br3_c
                    set
                        c_1_3 = l_c_1_3
                    where
                            master_id = l_new_master_id
                        and revision = l_revision
                        and ( c_1_3 is null
                              or ( c_1_3 is not null
                                   and c_1_3 != l_c_1_3 ) );

                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                              'New C_1_3 updated. Update rowcount : ' || to_char(sql%rowcount));
                exception
                    when others then
                        errorstring := errorstring
                                       || chr(10)
                                       || substr(sqlerrm, 1, 1000);

                        log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Case ID: '
                                  || l_new_master_id
                                  || '. '
                                  || errorstring
                                  || ' Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                        l_c_1_3 := null;
                end;

            end if;
      -- End of NVS-1382/HLP-9835
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Literature reference block - R3 C.4.R '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      ------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start ADDITIONAL_DOCS_C_1_6_1_R-block tag import..');
        begin
            for case_rec in (
                select
                    c_1_6_1_r_1,
                    c_1_6_1_r_2,
                    regexp_replace(c_1_6_1_r_2_file_name, '[*/:<>?\|]', '_') c_1_6_1_r_2_file_name,
                    c_1_6_1_r_2_media_type
                from
                    json_table ( l_json_text, '$.ADDITIONAL_DOCS_C_1_6_1_R[*]'
                        columns (
                            c_1_6_1_r_1 path '$.C_1_6_1_R_1',
                            c_1_6_1_r_2 clob path '$.C_1_6_1_R_2',   -- CLOB vs. BLOB in DB
                            c_1_6_1_r_2_file_name path '$.C_1_6_1_R_2_FILE_NAME',
                            c_1_6_1_r_2_media_type path '$.C_1_6_1_R_2_MEDIA_TYPE'
                        )
                    )
            ) loop 
 
         -- Convert mimetype (if already valid mime-type default to the provided value)   
                insert into gom_e2br3_c_1_6_1_r (
                    id,
                    master_id,
                    revision,
                    c_1_6_1_r_1,
                    c_1_6_1_r_2_file_name,
                    c_1_6_1_r_2_media_type,
                    last_modified_date
                ) values ( halo.gom_e2br3_c_1_6_1_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_1_6_1_r_1,
                           case_rec.c_1_6_1_r_2_file_name,
                           case_rec.c_1_6_1_r_2_media_type,
                           current_timestamp );

                begin
                    select
                        nvl(m.mimetype, case_rec.c_1_6_1_r_2_media_type)
                    into l_mimetype
                    from
                        dual
                        left join (
                            select
                                lv_charval3 mimetype
                            from
                                gom_lv
                            where
                                    lv_charval1 = case_rec.c_1_6_1_r_2_media_type
                                and lv_refid = 1001
                        ) m on 1 = 1;

                exception
                    when others then
                        l_mimetype := case_rec.c_1_6_1_r_2_media_type;
                end;

                gom_add_attachment(
                    p_master_id            => l_new_master_id,
                    p_revision             => l_revision,
                    p_object_store_ref_key =>
                                            case
                                                when case_rec.c_1_6_1_r_2_file_name is not null then
                                                    l_s3folder
                                                    || '/'
                                                    || get_unique_key(l_new_master_id)
                                                    || '/'
                                                    || case_rec.c_1_6_1_r_2_file_name
                                                else
                                                    null
                                            end,
                    p_filename             => case_rec.c_1_6_1_r_2_file_name,
                    p_title                => nvl(case_rec.c_1_6_1_r_1, case_rec.c_1_6_1_r_2_file_name),
                    p_description          => l_mimetype,
                    p_author               => '', 
            -- Do not set xml files as addtional (E2B) docs - an E2B should never have embedded XMLs (these files are typically the source docs. attached by integration processes)
                    p_comments             =>
                                case
                                    when l_mimetype = 'application/xml' then
                                        null
                                    else
                                        2
                                end,          /* Additional doc. type */
                    p_related_narrative    => '',
                    p_blob                 =>
                            case
                                when case_rec.c_1_6_1_r_2 is not null then
                                    apex_web_service.clobbase642blob(case_rec.c_1_6_1_r_2)
                                else
                                    null
                            end,
                    p_id                   => l_id
                ); 
 
         -- Send back a presigned URL to the caller if no binary file was provided 
                if
                    case_rec.c_1_6_1_r_2 is null
                    and case_rec.c_1_6_1_r_2_file_name is not null
                then
                    dbms_lob.append(l_presigned_url_list,
                                    l_presigned_separator
                                    || gom_s3_presigned_url(
                               p_object       => l_s3folder
                                           || '/'
                                           || get_unique_key(l_new_master_id, l_revision)
                                           || '/'
                                           || case_rec.c_1_6_1_r_2_file_name,
                               p_strip_quotes => 1,
                               p_type         => 'POST'
                           ));

                    dbms_lob.append(l_presigned_filename_list, l_presigned_separator || case_rec.c_1_6_1_r_2_file_name);
                    l_presigned_separator := ', '; -- Separate with ', ' after first occurence 
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'ADDITIONAL_DOCS_C_1_6_1_R: Appended item to presigned_url_list.');
                end if;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Documents held by sender block - R3 C.1.6.1.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start REPORTER_INFO_C_2_R-block tag import..');
        begin 
         /* CSSERVICE-135488 2021-01-25 PSP - Updated to avoid import of blank reporters */
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.REPORTER_INFO_C_2_R[*]'
                        columns (
                            c_2_r_1_1 path '$.C_2_R_1_1',
                            c_2_r_1_2 path '$.C_2_R_1_2',
                            c_2_r_1_3 path '$.C_2_R_1_3',
                            c_2_r_1_4 path '$.C_2_R_1_4',
                            c_2_r_2_1 path '$.C_2_R_2_1',
                            c_2_r_2_2 path '$.C_2_R_2_2',
                            c_2_r_2_3 path '$.C_2_R_2_3',
                            c_2_r_2_4 path '$.C_2_R_2_4',
                            c_2_r_2_5 path '$.C_2_R_2_5',
                            c_2_r_2_6 path '$.C_2_R_2_6',
                            c_2_r_2_7 path '$.C_2_R_2_7',
                            c_2_r_3 path '$.C_2_R_3',
                            c_2_r_4 path '$.C_2_R_4',   -- HLP-3444: Extension for MHRA (RedAnt) 
                            c_2_r_5 path '$.C_2_R_5',
                            reporteremailaddress path '$.REPORTEREMAILADDRESS',
                            reporter_fax path '$.REPORTER_FAX',
                            intermediary path '$.INTERMEDIARY',   -- HLP-8402: Add Intermediary fields
                            intermediary_type path '$.INTERMEDIARY_TYPE',   -- HLP-8402: Add Intermediary fields
                            is_reporter_contactable_flag path '$.IS_REPORTER_CONTACTABLE_FLAG',
                            is_correspondence_contact_flag path '$.IS_CORRESPONDENCE_CONTACT_FLAG',
                            report_media path '$.REPORT_MEDIA',
                            reporter_id path '$.REPORTER_ID',
                            ar_address path '$.AR_ADDRESS',
                            ar_building_num path '$.AR_BUILDING_NUM',
                            ar_single_reg_num path '$.AR_SINGLE_REG_NUM',
                            initr_allow_contact path '$.INITR_ALLOW_CONTACT',
                            initr_alt_email path '$.INITR_ALT_EMAIL',
                            initr_alt_fname path '$.INITR_ALT_FNAME',
                            initr_alt_lname path '$.INITR_ALT_LNAME',
                            initr_alt_phone path '$.INITR_ALT_PHONE',
                            initr_alt_phone_ext path '$.INITR_ALT_PHONE_EXT',
                            initr_fac_report_num path '$.INITR_FAC_REPORT_NUM',
                            initr_inform_mdso path '$.INITR_INFORM_MDSO',
                            initr_po_box path '$.INITR_PO_BOX',
                            initr_role path '$.INITR_ROLE',
                            initr_role_other path '$.INITR_ROLE_OTHER',
                            initr_street_num path '$.INITR_STREET_NUM',
                            mfr_address path '$.MFR_ADDRESS',
                            mfr_building_num path '$.MFR_BUILDING_NUM',
                            mfr_org_entity_id path '$.MFR_ORG_ENTITY_ID',
                            mfr_single_reg_num path '$.MFR_SINGLE_REG_NUM',
                            c_2_r_1_1_local path '$.C_2_R_1_1_LOCAL',
                            c_2_r_1_2_local path '$.C_2_R_1_2_LOCAL',
                            c_2_r_1_3_local path '$.C_2_R_1_3_LOCAL',
                            c_2_r_1_4_local path '$.C_2_R_1_4_LOCAL',
                            c_2_r_2_1_local path '$.C_2_R_2_1_LOCAL',
                            c_2_r_2_2_local path '$.C_2_R_2_2_LOCAL',
                            c_2_r_2_4_local path '$.C_2_R_2_4_LOCAL',
                            c_2_r_2_6_local path '$.C_2_R_2_6_LOCAL',
                            c_2_r_2_7_local path '$.C_2_R_2_7_LOCAL',
                            is_reporter_consent_flag path '$.IS_REPORTER_CONSENT_FLAG',
                            is_reporter_contact_fu_flag path '$.IS_REPORTER_CONTACT_FU_FLAG',
                            reporteremailaddress_local path '$.REPORTEREMAILADDRESS_LOCAL',
                            healthcare_facility_name path '$.HEALTHCARE_FACILITY_NAME',
                            mfr_contacted_flag path '$.MFR_CONTACTED_FLAG',
                            organization_number path '$.ORGANIZATION_NUMBER',
                            other_reporter_type_text path '$.OTHER_REPORTER_TYPE_TEXT',
                            reporter_institution path '$.REPORTER_INSTITUTION',
                            status_reporter path '$.STATUS_REPORTER'
                        )
                    )
                where
                    c_2_r_1_1 is not null
                    or c_2_r_1_2 is not null
                    or c_2_r_1_3 is not null
                    or c_2_r_1_4 is not null
                    or c_2_r_2_1 is not null
                    or c_2_r_2_2 is not null
                    or c_2_r_2_3 is not null
                    or c_2_r_2_4 is not null
                    or c_2_r_2_5 is not null
                    or c_2_r_2_6 is not null
                    or c_2_r_2_7 is not null
                    or c_2_r_3 is not null
                    or c_2_r_4 is not null
                    or c_2_r_5 is not null
            ) loop 
            -- Lookup resolutions
                v_intermediary_id := get_intermediary_id(case_rec.intermediary);   -- HLP-8402
                v_intermediary_type_id := get_intermediary_type_id(case_rec.intermediary_type);   -- HLP-8402
 
            -- Insert
                insert into gom_e2br3_c_2_r (
                    id,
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
                    c_2_r_4,   -- HLP-3444: Extension for MHRA (RedAnt)
                    c_2_r_5,
                    reporteremailaddress,
                    reporter_fax,
                    intermediary_id,   -- HLP-8402
                    intermediary_type_id,   -- HLP-8402
                    is_reporter_contactable_flag,
                    is_correspondence_contact_flag,
                    report_media,
                    reporter_id,
                    ar_address,
                    ar_building_num,
                    ar_single_reg_num,
                    initr_allow_contact,
                    initr_alt_email,
                    initr_alt_fname,
                    initr_alt_lname,
                    initr_alt_phone,
                    initr_alt_phone_ext,
                    initr_fac_report_num,
                    initr_inform_mdso,
                    initr_po_box,
                    initr_role,
                    initr_role_other,
                    initr_street_num,
                    mfr_address,
                    mfr_building_num,
                    mfr_org_entity_id,
                    mfr_single_reg_num,
                    c_2_r_1_1_local,
                    c_2_r_1_2_local,
                    c_2_r_1_3_local,
                    c_2_r_1_4_local,
                    c_2_r_2_1_local,
                    c_2_r_2_2_local,
                    c_2_r_2_4_local,
                    c_2_r_2_6_local,
                    c_2_r_2_7_local,
                    is_reporter_consent_flag,
                    is_reporter_contact_fu_flag,
                    reporteremailaddress_local,
                    healthcare_facility_name,
                    mfr_contacted_flag,
                    organization_number,
                    other_reporter_type_text,
                    reporter_institution,
                    status_reporter,
                    last_modified_date
                ) values ( gom_e2br3_c_2_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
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
               -- Qualification is a custom code list
                           case_rec.c_2_r_4,   -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.c_2_r_5,
                           case_rec.reporteremailaddress,
                           case_rec.reporter_fax,
                           v_intermediary_id,   -- HLP-8402
                           v_intermediary_type_id,   -- HLP-8402
                           get_boolean_id(case_rec.is_reporter_contactable_flag),
                           get_boolean_id(case_rec.is_correspondence_contact_flag),
                           case_rec.report_media,
                           case_rec.reporter_id,
                           case_rec.ar_address,
                           case_rec.ar_building_num,
                           case_rec.ar_single_reg_num,
                           case_rec.initr_allow_contact,
                           case_rec.initr_alt_email,
                           case_rec.initr_alt_fname,
                           case_rec.initr_alt_lname,
                           case_rec.initr_alt_phone,
                           case_rec.initr_alt_phone_ext,
                           case_rec.initr_fac_report_num,
                           case_rec.initr_inform_mdso,
                           case_rec.initr_po_box,
                           case_rec.initr_role,
                           case_rec.initr_role_other,
                           case_rec.initr_street_num,
                           case_rec.mfr_address,
                           case_rec.mfr_building_num,
                           case_rec.mfr_org_entity_id,
                           case_rec.mfr_single_reg_num,
                           case_rec.c_2_r_1_1_local,
                           case_rec.c_2_r_1_2_local,
                           case_rec.c_2_r_1_3_local,
                           case_rec.c_2_r_1_4_local,
                           case_rec.c_2_r_2_1_local,
                           case_rec.c_2_r_2_2_local,
                           case_rec.c_2_r_2_4_local,
                           case_rec.c_2_r_2_6_local,
                           case_rec.c_2_r_2_7_local,
                           case_rec.is_reporter_consent_flag,
                           case_rec.is_reporter_contact_fu_flag,
                           case_rec.reporteremailaddress_local,
                           case_rec.healthcare_facility_name,
                           case_rec.mfr_contacted_flag,
                           case_rec.organization_number,
                           case_rec.other_reporter_type_text,
                           case_rec.reporter_institution,
                           case_rec.status_reporter,
                           current_timestamp );

                if nvl(case_rec.c_2_r_5, 0) = 1 then
                    l_prim_rep_qual := case_rec.c_2_r_4;
                end if;   -- NVS-911

                if (
                    nvl(case_rec.c_2_r_5, 0) = 1
                    and upper(case_rec.c_2_r_3) not in ( 'EN', 'ENG' )
                ) then
                 -- HLP-10588
                    select
                        count(*)
                    into l_check
                    from
                        gom_process_master_x_territory
                    where
                            gxt_master_id = l_new_master_id
                        and gxt_revision = l_revision
                        and is_primary = 1;

                    if l_check = 0 then
                        insert into gom_process_master_x_territory (
                            gxt_id,
                            gxt_master_id,
                            gxt_revision,
                            gxt_territory_id,
                            is_primary
                        ) values ( halo.gom_process_master_x_territory_seq.nextval,
                                   l_new_master_id,
                                   l_revision,
                                   (
                                       select
                                           territory_id
                                       from
                                           halo.view_territories vt
                                       where
                                           vt.iso2char = case_rec.c_2_r_3
                                           or vt.iso3char = case_rec.c_2_r_3
                                   ),
                                   case
                                       when case_rec.c_2_r_5 = 1
                                            and l_check = 0 then
                                           1
                                       else
                                           0
                                   end
                        );

                    end if;

                end if;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Primary source(s) of information block - R3 C.2.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      ------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Reported HCP');
        begin
            if l_prim_rep_qual != -1 then
                select
                    lv_numval4
                into l_hcp_reported
                from
                    gom_lv
                where
                        lv_refid = 507
                    and lv_numval1 = l_prim_rep_qual;

                update gom_e2br3_c tgt
                set
                    hcpreported = l_hcp_reported
                where
                        master_id = l_new_master_id
                    and revision = l_revision;

            else      -- WHEN NO QUALIFICATION IS THERE
                update gom_e2br3_c tgt
                set
                    tgt.hcpreported = 0
                where
                        master_id = l_new_master_id
                    and revision = l_revision;

            end if;
        exception
            when others then
                errorstring := 'HALO R3 tables - gom_e2br3_c HCPREPORTED '
                               || substr(sqlerrm, 1, 1000);
                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;  
      ------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start STUDY_INFO_C_5_1_R-block tag import..');
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.STUDY_INFO_C_5_1_R[*]'
                        columns (
                            c_5_1_r_1 path '$.C_5_1_R_1',
                            c_5_1_r_2 path '$.C_5_1_R_2',
                            c_5_1_r_3 path '$.C_5_1_R_3'           --HLP-6315
                        )
                    )
            ) loop
                insert into gom_e2br3_c_5_1_r (
                    id,
                    master_id,
                    revision,
                    c_5_1_r_1,
                    c_5_1_r_2,
                    c_5_1_r_3,
                    last_modified_date
                ) values ( gom_e2br3_c_5_1_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.c_5_1_r_1,
                           case_rec.c_5_1_r_2,
                           case_rec.c_5_1_r_3,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Study registration block - R3 C.5.1.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
      -------------------------------------------------------------------------------- 

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start GOM_E2BR3_C_X_REFERENCES-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.C_X_REFERENCES[*]'
                        columns (
                            ref_type path '$.REF_TYPE',
                            ref_value path '$.REF_VALUE'
                        )
                    )
            ) loop
                insert into gom_e2br3_c_x_references (
                    gom_e2br3_c_x_references_id,
                    master_id,
                    revision,
                    ref_type,
                    ref_value,
                    last_modified_date
                ) values ( seq_gom_e2br3_c_x_refs_pk.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.ref_type,
                           case_rec.ref_value,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - GOM_E2BR3_C_X_REFERENCES '
                               || substr(sqlerrm, 1, 4000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;
 
      --------------------------------------------------------------------------------
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start GOM_ATTACHMENT -block tag import..');
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.REFERENCE_NOTES[*]'
                        columns (
                            reference_notes path '$.INCIDENT_REFERENCE_NOTES'
                        )
                    )
            ) loop
                insert into gom_attachment (
                    id,
                    master_id,
                    revision,
                    reference_notes,
                    last_modified_date
                ) values ( gom_attachments_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.reference_notes,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in GOM_ATTACHMENT'
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      /*******************************************************D Block STARTS******************************************************************/

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PATIENT_D-block import. Case ID: ' || l_new_master_id);
        declare
            l_patient_race_str varchar2(4000) := '';
            l_race_mapped      varchar2(100);
            l_patient_etch     varchar2(100);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PATIENT_D'
                        columns (
                            d_2_1 path '$.D_2_1',
                            d_2_2a path '$.D_2_2A',
                            d_2_2b path '$.D_2_2B',
                            d_2_2_1a path '$.D_2_2_1A',
                            d_2_2_1b path '$.D_2_2_1B',
                            d_2_3 path '$.D_2_3',
                            d_3 path '$.D_3',
                            d_4 path '$.D_4',
                            d_5 path '$.D_5',
                            d_6 path '$.D_6',
                            d_7_3 path '$.D_7_3',
                            d_9_1 path '$.D_9_1',
                            d_9_3 path '$.D_9_3',
                            d_1 path '$.D_1',
                            d_1_1_1 path '$.D_1_1_1',
                            d_1_1_2 path '$.D_1_1_2',
                            d_1_1_3 path '$.D_1_1_3',
                            d_1_1_4 path '$.D_1_1_4',
                            d_10_1 path '$.D_10_1',
                            d_10_2_1 path '$.D_10_2_1',
                            d_10_2_2a path '$.D_10_2_2A',
                            d_10_2_2b path '$.D_10_2_2B',
                            d_10_3 path '$.D_10_3',
                            d_10_4 path '$.D_10_4',
                            d_10_5 path '$.D_10_5',
                            d_10_6 path '$.D_10_6',
                            d_7_2 clob path '$.D_7_2',
                            d_10_7_2 clob path '$.D_10_7_2',
                            patient_company_code path '$.PATIENT_COMPANY_CODE', -- DL added for MHRA 
                            patient_given_name path '$.PATIENT_GIVEN_NAME', -- DL added for MHRA 
                            resultstestsprocedures_b_3_2 path '$.RESULTSTESTSPROCEDURES_B_3_2',
                            patientethnicity path '$.PATIENTETHNICITY',   -- HLP-3444: Extension for MHRA (RedAnt)
                            parentagegroup path '$.PARENTAGEGROUP',   -- HLP-3444: Extension for MHRA (RedAnt)
                            parent_socialsec_number path '$.PARENT_SOCIALSEC_NUMBER',   -- HLP-4254: DKMA Custom fields
                            patient_socialsec_number path '$.PATIENT_SOCIALSEC_NUMBER',   -- HLP-4254: DKMA Custom fields
                            pregnant path '$.PREGNANT', -- HLP-6280, will create a keyword in the case if provided,
                            is_pregnant path '$.IS_PREGNANT',
                            preg_due_date path '$.PREG_DUE_DATE',
                            preg_num_of_fetus path '$.PREG_NUM_OF_FETUS',
                            preg_prospective path '$.PREG_PROSPECTIVE',
                            is_pregnant_id path '$.IS_PREGNANT_ID',
                            patient_race format json path '$.PATIENT_RACE',
                            parent_race format json path '$.PARENT_RACE',
                            corona_confirmed_flag path '$.CORONA_CONFIRMED_FLAG',
                            d_1_local path '$.D_1_LOCAL',
                            d_10_1_local path '$.D_10_1_LOCAL',
                            d_7_2_local path '$.D_7_2_LOCAL',
                            d_7_3_local path '$.D_7_3_LOCAL',
                            imdrf_missing_code_health_effect path '$.IMDRF_MISSING_CODE_HEALTH_EFFECT',
                            incision_site path '$.INCISION_SITE',
                            num_patients_involved path '$.NUM_PATIENTS_INVOLVED',
                            patient_medical_institution_local path '$.PATIENT_MEDICAL_INSTITUTION_LOCAL',
                            patient_pregnancy_description_local path '$.PATIENT_PREGNANCY_DESCRIPTION_LOCAL',
                            study_patient_num path '$.INCIDENT_PATIENT_STUDY_NUM',
                            neonate_del_date path '$.NEONATE_DEL_DATE',
                            d_10_7_2_local path '$.D_10_7_2_LOCAL',
                            patient_id path '$.PATIENT_ID',
                            randomization_number path '$.RANDOMIZATION_NUMBER
'
                        )
                    )
            ) loop 
--            v_due_date := to_date(to_date(case_rec.INCIDENT_PATIENT_PREGNANCY_DUE_DATE,'YYYY-MM-DD"T"HH24:MI:SS'),'DD-MM-YYYY');   -- AG
                if case_rec.preg_due_date is null then
                    v_due_date := null;
                else
                    v_due_date := to_date ( case_rec.preg_due_date, 'DD-MM-YYYY' );
                end if;
 
            -- for NEONATE_DEL_DATE by Aditya
                begin
                    l_del_date := length(case_rec.neonate_del_date);
                    if ( l_del_date > 0 ) then
                        if ( l_del_date = 14 ) then
                            l_neonate_del_date := to_date ( case_rec.neonate_del_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_del_date = 8 ) then
                            l_neonate_del_date := to_date ( case_rec.neonate_del_date, 'YYYYMMDD' );
                        else
                            case_rec.neonate_del_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for NEONATE_DEL_DATE: '
                                           || case_rec.neonate_del_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value NEONATE_DEL_DATE: '
                                       || case_rec.neonate_del_date;

                        case_rec.neonate_del_date := null;
                end;

                l_patient_race_str := '';
                for race_val in (
                    select
                        value as race_value
                    from
                        json_table ( l_json_text, '$.PATIENT_D.PATIENT_RACE[*]'
                            columns (
                                value varchar2 ( 100 ) path '$'
                            )
                        )
                ) loop
                    begin
                        if race_val.race_value in ( 'NA', 'MSK', 'UNK', 'OTH' ) then
                            l_race_mapped := race_val.race_value;
                        else
                            begin
                                select
                                    to_char(lv_numval1)
                                into l_race_mapped
                                from
                                    gom_lv
                                where
                                        lv_refid = 104824
                                    and lv_charval2 = race_val.race_value
                                    and rownum = 1;

                            exception
                                when no_data_found then
                                    l_race_mapped := race_val.race_value;
                            end;
                        end if;

                        if l_patient_race_str is null
                           or l_patient_race_str = '' then
                            l_patient_race_str := l_race_mapped;
                        else
                            l_patient_race_str := l_patient_race_str
                                                  || ':'
                                                  || l_race_mapped;
                        end if;

                    end;
                end loop;

                begin
                    l_patient_etch := null;
                    select
                        b
                    into l_patient_etch
                    from
                        (
                            select
                                to_char(lv_numval1) as b,
                                lv_charval2         as c
                            from
                                gom_lv
                            where
                                lv_refid = 192
                        ) t
                    where
                        t.c = case_rec.patientethnicity;

                exception
                    when no_data_found then
                        l_patient_etch := case_rec.patientethnicity;
                end;

                delete from gom_e2br3_d
                where
                        master_id = l_new_master_id
                    and revision = l_revision; --Needs to be cleared if the user already opened the form
                insert into gom_e2br3_d (
                    id,
                    master_id,
                    revision,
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
                    d_9_1,
                    d_9_3,
                    d_1,
                    d_1_1_1,
                    d_1_1_2,
                    d_1_1_3,
                    d_1_1_4,
                    d_10_1,
                    d_10_2_1,
                    d_10_2_2a,
                    d_10_2_2b,
                    d_10_3,
                    d_10_4,
                    d_10_5,
                    d_10_6,
                    d_10_7_2,
                    patient_company_code,   -- DL added for MHRA 
                    patient_given_name,     -- DL added for MHRA 
                    resultstestsprocedures,
                    patientethnicity,   -- HLP-3444: Extension for MHRA (RedAnt)
                    parentagegroup,   -- HLP-3444: Extension for MHRA (RedAnt)
                    parent_socialsec_number,   -- HLP-4254: DKMA Custom field
                    patient_socialsec_number,   -- HLP-4254: DKMA Custom field
                    is_pregnant,
                    preg_due_date,
                    preg_num_of_fetus,
                    preg_prospective,
                    is_pregnant_id,
                    patient_race,
                    parent_race,
                    corona_confirmed_flag,
                    d_1_local,
                    d_10_1_local,
                    d_7_2_local,
                    d_7_3_local,
                    imdrf_missing_code_health_effect,
                    incision_site,
                    num_patients_involved,
                    patient_medical_institution_local,
                    patient_pregnancy_description_local,
                    study_patient_num,
                    neonate_del_date,
                    d_10_7_2_local,
                    patient_id,
                    randomization_number,
                    last_modified_date
                ) values ( gom_e2br3_d_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.d_2_1,
                           case_rec.d_2_2a,
                           case_rec.d_2_2b,
                           case_rec.d_2_2_1a,
                           case_rec.d_2_2_1b,
                           case_rec.d_2_3,
                           ( round(case_rec.d_3, 2) ), -- Supports up to two decimals in HALO
                           ( round(case_rec.d_4) ), -- Not supporting decimals in HALO (or R3)
                           case_rec.d_5,
                           case_rec.d_6,
                           case_rec.d_7_2,
                           case_rec.d_7_3,
                           case_rec.d_9_1,
                           case_rec.d_9_3,
                           case_rec.d_1,
                           case_rec.d_1_1_1,
                           case_rec.d_1_1_2,
                           case_rec.d_1_1_3,
                           case_rec.d_1_1_4,
                           case_rec.d_10_1,
                           case_rec.d_10_2_1,
                           case_rec.d_10_2_2a,
                           case_rec.d_10_2_2b,
                           case_rec.d_10_3,
                           ( round(case_rec.d_10_4, 2) ), -- Supports up to two decimals in HALO
                           ( round(case_rec.d_10_5) ), -- Does not support decimals in HALO (or R3)
                           case_rec.d_10_6,
                           case_rec.d_10_7_2,
                           case_rec.patient_company_code,      -- DL added for MHRA 
                           case_rec.patient_given_name,        -- DL added for MHRA 
                           case_rec.resultstestsprocedures_b_3_2,
                           l_patient_etch,   -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.parentagegroup,   -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.parent_socialsec_number,   -- HLP-4254: DKMA Custom field
                           case_rec.patient_socialsec_number,   -- HLP-4254: DKMA Custom field
                           case_rec.is_pregnant,
                           v_due_date,   -- AG
                           case_rec.preg_num_of_fetus,
                           case_rec.preg_prospective,
                           case_rec.is_pregnant_id,
                           l_patient_race_str,
                           trim(replace(
                               rtrim(
                                   ltrim(case_rec.parent_race, '["'),
                                   '"]'
                               ),
                               '","',
                               ':'
                           )),
                           case_rec.corona_confirmed_flag,
                           case_rec.d_1_local,
                           case_rec.d_10_1_local,
                           case_rec.d_7_2_local,
                           case_rec.d_7_3_local,
                           case_rec.imdrf_missing_code_health_effect,
                           case_rec.incision_site,
                           case_rec.num_patients_involved,
                           case_rec.patient_medical_institution_local,
                           case_rec.patient_pregnancy_description_local,
                           case_rec.study_patient_num,
                           l_neonate_del_date,
                           case_rec.d_10_7_2_local,
                           case_rec.patient_id,
                           case_rec.randomization_number,
                           current_timestamp ); 
 
            -- Sync. PREGNANT keyword    
                gom_add_keywords(
                    p_master_id => l_new_master_id,
                    p_keyword   => case_rec.pregnant,
                    p_context   => 'PREGNANT',
                    p_update    => 1
                );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Patient block - R3 D '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'End D-block import. Case ID: ' || l_new_master_id); 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PARENT_MED_HIST_D_10_7_1-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PARENT_MED_HIST_D_10_7_1[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            d_10_7_1_r_1a path '$.D_10_7_1_R_1A',
                            d_10_7_1_r_1b path '$.D_10_7_1_R_1B',
                            d_10_7_1_r_2 path '$.D_10_7_1_R_2',
                            d_10_7_1_r_3 path '$.D_10_7_1_R_3',
                            d_10_7_1_r_4 path '$.D_10_7_1_R_4',
                            d_10_7_1_r_5 path '$.D_10_7_1_R_5',
                            d_10_7_1_r_1b_pt_code path '$.D_10_7_1_R_1B_PT_CODE',     -- HLP-6330
                            d_10_7_1_r_1b_hlt_code path '$.D_10_7_1_R_1B_HLT_CODE',    -- HLP-6330
                            d_10_7_1_r_1b_hlgt_code path '$.D_10_7_1_R_1B_HLGT_CODE',   -- HLP-6330
                            d_10_7_1_r_1b_soc_code path '$.D_10_7_1_R_1B_SOC_CODE',    -- HLP-6330
                            d_10_7_1_r_5_local path '$.D_10_7_1_R_5_LOCAL'
                        )
                    )
            ) loop
                insert into gom_e2br3_d_10_7_1_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    d_10_7_1_r_1a,
                    d_10_7_1_r_1b,
                    d_10_7_1_r_2,
                    d_10_7_1_r_3,
                    d_10_7_1_r_4,
                    d_10_7_1_r_5,
                    d_10_7_1_r_1b_pt_code,
                    d_10_7_1_r_1b_hlt_code,
                    d_10_7_1_r_1b_hlgt_code,
                    d_10_7_1_r_1b_soc_code,
                    d_10_7_1_r_5_local,
                    last_modified_date
                ) values ( gom_e2br3_d_7_1_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.d_10_7_1_r_1a,
                           case_rec.d_10_7_1_r_1b,
                           case_rec.d_10_7_1_r_2,
                           case_rec.d_10_7_1_r_3,
                           case_rec.d_10_7_1_r_4,
                           case_rec.d_10_7_1_r_5,
                           case_rec.d_10_7_1_r_1b_pt_code,
                           case_rec.d_10_7_1_r_1b_hlt_code,
                           case_rec.d_10_7_1_r_1b_hlgt_code,
                           case_rec.d_10_7_1_r_1b_soc_code,
                           case_rec.d_10_7_1_r_5_local,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Structured information of parent block - R3 D.10.7.1.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PAT_HIST_D_7_1-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PAT_HIST_D_7_1[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            d_7_1_r_1a path '$.D_7_1_R_1A',
                            d_7_1_r_1b path '$.D_7_1_R_1B',
                            d_7_1_r_2 path '$.D_7_1_R_2',
                            d_7_1_r_3 path '$.D_7_1_R_3',
                            d_7_1_r_4 path '$.D_7_1_R_4',
                            d_7_1_r_5 path '$.D_7_1_R_5',
                            d_7_1_r_6 path '$.D_7_1_R_6',
                            d_7_1_r_localtext path '$."D_7_1_R-LOCALTEXT"',   -- HLP-4254: DKMA Custom fields
                            d_7_1_r_locallang path '$."D_7_1_R-LOCALLANG"',   -- HLP-4254: DKMA Custom fields
                            d_7_1_r_1b_pt_code path '$.D_7_1_R_1B_PT_CODE',     -- HLP-6330
                            d_7_1_r_1b_hlt_code path '$.D_7_1_R_1B_HLT_CODE',    -- HLP-6330
                            d_7_1_r_1b_hlgt_code path '$.D_7_1_R_1B_HLGT_CODE',   -- HLP-6330
                            d_7_1_r_1b_soc_code path '$.D_7_1_R_1B_SOC_CODE',    -- HLP-6330
                            d_7_1_r_5_local path '$.D_7_1_R_5_LOCAL'
                        )
                    )
            ) loop
                insert into gom_e2br3_d_7_1_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    d_7_1_r_1a,
                    d_7_1_r_1b,
                    d_7_1_r_2,
                    d_7_1_r_3,
                    d_7_1_r_4,
                    d_7_1_r_5,
                    d_7_1_r_5_local,   -- HLP-4254: DKMA Custom fields
                    d_7_1_r_locallang,   -- HLP-4254: DKMA Custom fields
                    d_7_1_r_6,
                    d_7_1_r_1b_pt_code,  -- HLP-6330
                    d_7_1_r_1b_hlt_code,    -- HLP-6330
                    d_7_1_r_1b_hlgt_code,   -- HLP-6330
                    d_7_1_r_1b_soc_code,    -- HLP-6330
                    last_modified_date
                ) values ( gom_e2br3_d_7_1_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.d_7_1_r_1a,
                           case_rec.d_7_1_r_1b,
                           case_rec.d_7_1_r_2,
                           case_rec.d_7_1_r_3,
                           case_rec.d_7_1_r_4,
                           case_rec.d_7_1_r_5,
                           case_rec.d_7_1_r_5_local,  -- HLP-4254: DKMA Custom fields
                           case_rec.d_7_1_r_locallang,  -- HLP-4254: DKMA Custom fields
                           case_rec.d_7_1_r_6,
                           case_rec.d_7_1_r_1b_pt_code,  -- HLP-6330
                           case_rec.d_7_1_r_1b_hlt_code,    -- HLP-6330
                           case_rec.d_7_1_r_1b_hlgt_code,   -- HLP-6330
                           case_rec.d_7_1_r_1b_soc_code,    -- HLP-6330
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Structured information on relevant medical history block - R3 D.7.1.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PARENT_PAST_HIST_D_10_8-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PARENT_PAST_HIST_D_10_8[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            d_10_8_r_1 path '$.D_10_8_R_1',
                            d_10_8_r_2a path '$.D_10_8_R_2A',
                            d_10_8_r_2b path '$.D_10_8_R_2B',
                            d_10_8_r_3a path '$.D_10_8_R_3A',
                            d_10_8_r_3b path '$.D_10_8_R_3B',
                            d_10_8_r_4 path '$.D_10_8_R_4',
                            d_10_8_r_5 path '$.D_10_8_R_5',
                            d_10_8_r_6a path '$.D_10_8_R_6A',
                            d_10_8_r_6b path '$.D_10_8_R_6B',
                            d_10_8_r_7a path '$.D_10_8_R_7A',
                            d_10_8_r_7b path '$.D_10_8_R_7B',
                            drug_name_override path '$.DRUG_NAME_OVERRIDE',
                            mpid_target_override path '$.MPID_TARGET_OVERRIDE',
                            phpid_target_override path '$.PHPID_TARGET_OVERRIDE',
                            migration_drug_term path '$.MIGRATION_DRUG_TERM',
                            migration_drug_code path '$.MIGRATION_DRUG_CODE',
                            migration_drug_type path '$.MIGRATION_DRUG_TYPE',
                            d_10_8_r_1_eu_1_invented_name path '$.D_10_8_R_1_EU_1_INVENTED_NAME',
                            d_10_8_r_1_eu_2_scientific_name path '$.D_10_8_R_1_EU_2_SCIENTIFIC_NAME',
                            d_10_8_r_1_eu_3_trademark_name path '$.D_10_8_R_1_EU_3_TRADEMARK_NAME',
                            d_10_8_r_1_eu_4_strength_name path '$.D_10_8_R_1_EU_4_STRENGTH_NAME',
                            d_10_8_r_1_eu_5_form_name path '$.D_10_8_R_1_EU_5_FORM_NAME',
                            formulation_freetext_local path '$.FORMULATION_FREETEXT_LOCAL',
                            d_10_8_r_1_local path '$.D_10_8_R_1_LOCAL'
                        )
                    )
            ) loop
                insert into gom_e2br3_d_10_8_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    d_10_8_r_1,
                    d_10_8_r_2a,
                    d_10_8_r_2b,
                    d_10_8_r_3a,
                    d_10_8_r_3b,
                    d_10_8_r_4,
                    d_10_8_r_5,
                    d_10_8_r_6a,
                    d_10_8_r_6b,
                    d_10_8_r_7a,
                    d_10_8_r_7b,
                    drug_name_override,
                    mpid_target_override,
                    phpid_target_override,
                    migration_drug_term,
                    migration_drug_code,
                    migration_drug_type,
                    d_10_8_r_1_eu_1_invented_name,
                    d_10_8_r_1_eu_2_scientific_name,
                    d_10_8_r_1_eu_3_trademark_name,
                    d_10_8_r_1_eu_4_strength_name,
                    d_10_8_r_1_eu_5_form_name,
                    formulation_freetext_local,
                    d_10_8_r_1_local,
                    last_modified_date
                ) values ( gom_e2br3_d_10_8_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.d_10_8_r_1,
                           case_rec.d_10_8_r_2a, --to_timestamp(REPLACE(case_rec.d_10_8_r_2a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.d_10_8_r_2b,
                           case_rec.d_10_8_r_3a, --to_timestamp(REPLACE(case_rec.d_10_8_r_3a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.d_10_8_r_3b,
                           case_rec.d_10_8_r_4,
                           case_rec.d_10_8_r_5,
                           case_rec.d_10_8_r_6a,
                           case_rec.d_10_8_r_6b,
                           case_rec.d_10_8_r_7a,
                           case_rec.d_10_8_r_7b,
                           case_rec.drug_name_override,
            -- Attempt to convert ID to C3 from WhoDrug B3 - if nothing found, just insert as it is 
                           nvl((
                               select
                                   med_prod_id
                               from
                                   whodd_c_med_prod
                               where
                                       to_char(drug_record_num) = substr(case_rec.mpid_target_override, 1, 6)
                                   and seq_num1 = substr(case_rec.mpid_target_override, 7, 2)
                                   and seq_num2 = substr(case_rec.mpid_target_override, 9, 3)
                                   and rownum = 1
                           ),
                               case_rec.mpid_target_override),
                           case_rec.phpid_target_override,
                           case_rec.migration_drug_term,
                           case_rec.migration_drug_code,
                           case_rec.migration_drug_type,
                           case_rec.d_10_8_r_1_eu_1_invented_name,
                           case_rec.d_10_8_r_1_eu_2_scientific_name,
                           case_rec.d_10_8_r_1_eu_3_trademark_name,
                           case_rec.d_10_8_r_1_eu_4_strength_name,
                           case_rec.d_10_8_r_1_eu_5_form_name,
                           case_rec.formulation_freetext_local,
                           case_rec.d_10_8_r_1_local,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Relevant past drug history of parent block - R3 D.10.8.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;
 
	  --------------------------------------------------------------------------------

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start GOM_E2BR3_D_10_8_R_SUBSTANCE-block import. Case ID: ' || l_new_master_id);
        declare
            v_sub_id number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PAT_PARENT_PAST_DRUG_D_10_8_R_SUBSTANCE[*]'
                        columns (
                            migration_substance_code path '$.MIGRATION_SUBSTANCE_CODE',
                            migration_substance_term path '$.MIGRATION_SUBSTANCE_TERM',
                            migration_substance_type path '$.MIGRATION_SUBSTANCE_TYPE',
                            seq_num path '$.SEQ_NUM',
                            subid path '$.SUBID',
                            subid_target_override path '$.SUBID_TARGET_OVERRIDE',
                            subid_version path '$.SUBID_VERSION',
                            substance_name path '$.SUBSTANCE_NAME',
                            substance_name_override path '$.SUBSTANCE_NAME_OVERRIDE',
                            substance_strength_unit path '$.SUBSTANCE_STRENGTH_UNIT',
                            substance_strength_value path '$.SUBSTANCE_STRENGTH_VALUE',
                            whodrug_id path '$.WHODRUG_ID',
                            whodrug_version path '$.WHODRUG_VERSION',
                            map_icsr_substance_term_id path '$.MAP_ICSR_SUBSTANCE_TERM_ID'
                        )
                    )
            ) loop
                select
                    min(lk.id)
                into v_sub_id
                from
                    gom_e2br3_d_10_8_r lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(lk.seq_num, case_rec.seq_num)
                having
                    count(1) = 1;

                insert into gom_e2br3_d_10_8_r_substance (
                    id,
                    master_id,
                    revision,
                    gom_e2br3_d_10_8_r_id,
                    migration_substance_code,
                    migration_substance_term,
                    migration_substance_type,
                    seq_num,
                    subid,
                    subid_target_override,
                    subid_version,
                    substance_name,
                    substance_name_override,
                    substance_strength_unit,
                    substance_strength_value,
                    whodrug_id,
                    whodrug_version,
                    map_icsr_substance_term_id,
                    last_modified_date
                ) values ( gom_e2br3_d_10_8_r_substance_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           v_sub_id,
                           case_rec.migration_substance_code,
                           case_rec.migration_substance_term,
                           case_rec.migration_substance_type,
                           case_rec.seq_num,
                           case_rec.subid,
                           case_rec.subid_target_override,
                           case_rec.subid_version,
                           case_rec.substance_name,
                           case_rec.substance_name_override,
                           case_rec.substance_strength_unit,
                           case_rec.substance_strength_value,
                           case_rec.whodrug_id,
                           case_rec.whodrug_version,
                           case_rec.map_icsr_substance_term_id,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - GOM_E2BR3_D_10_8_R_SUBSTANCE '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PAT_PAST_DRUG_D_8_R-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PAT_PAST_DRUG_D_8_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            d_8_r_1 path '$.D_8_R_1',
                            d_8_r_2a path '$.D_8_R_2A',
                            d_8_r_2b path '$.D_8_R_2B',
                            d_8_r_3a path '$.D_8_R_3A',
                            d_8_r_3b path '$.D_8_R_3B',
                            d_8_r_4 path '$.D_8_R_4',
                            d_8_r_5 path '$.D_8_R_5',
                            d_8_r_6a path '$.D_8_R_6A',
                            d_8_r_6b path '$.D_8_R_6B',
                            d_8_r_7a path '$.D_8_R_7A',
                            d_8_r_7b path '$.D_8_R_7B',
                            drug_name_override path '$.DRUG_NAME_OVERRIDE',
                            mpid_target_override path '$.MPID_TARGET_OVERRIDE',
                            phpid_target_override path '$.PHPID_TARGET_OVERRIDE',
                            migration_drug_term path '$.MIGRATION_DRUG_TERM',
                            migration_drug_code path '$.MIGRATION_DRUG_CODE',
                            migration_drug_type path '$.MIGRATION_DRUG_TYPE',
                            d_8_r_1_eu_1_invented_name path '$.D_8_R_1_EU_1_INVENTED_NAME',
                            d_8_r_1_eu_2_scientific_name path '$.D_8_R_1_EU_2_SCIENTIFIC_NAME',
                            d_8_r_1_eu_3_trademark_name path '$.D_8_R_1_EU_3_TRADEMARK_NAME',
                            d_8_r_1_eu_4_strength_name path '$.D_8_R_1_EU_4_STRENGTH_NAME',
                            d_8_r_1_eu_5_form_name path '$.D_8_R_1_EU_5_FORM_NAME',
                            condition_type_id path '$.CONDITION_TYPE_ID',
                            d_8_r_1_eu_6_container_name path '$.D_8_R_1_EU_6_CONTAINER_NAME',
                            d_8_r_1_eu_8_intended_use path '$.D_8_R_1_EU_8_INTENDED_USE',
                            formulation_freetext_local path '$.FORMULATION_FREETEXT_LOCAL',
                            d_8_r_1_local path '$.D_8_R_1_LOCAL'
                        )
                    )
            ) loop
                v_condition_type_id := get_condition_type_id(case_rec.condition_type_id);
                insert into gom_e2br3_d_8_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    d_8_r_1,
                    d_8_r_2a,
                    d_8_r_2b,
                    d_8_r_3a,
                    d_8_r_3b,
                    d_8_r_4,
                    d_8_r_5,
                    d_8_r_6a,
                    d_8_r_6b,
                    d_8_r_7a,
                    d_8_r_7b,
                    drug_name_override,
                    mpid_target_override,
                    phpid_target_override,
                    migration_drug_term,
                    migration_drug_code,
                    migration_drug_type,
                    d_8_r_1_eu_1_invented_name,
                    d_8_r_1_eu_2_scientific_name,
                    d_8_r_1_eu_3_trademark_name,
                    d_8_r_1_eu_4_strength_name,
                    d_8_r_1_eu_5_form_name,
                    condition_type_id,
                    d_8_r_1_eu_6_container_name,
                    d_8_r_1_eu_8_intended_use,
                    formulation_freetext_local,
                    d_8_r_1_local,
                    last_modified_date
                ) values ( gom_e2br3_d_8_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.d_8_r_1,
                           case_rec.d_8_r_2a, --to_timestamp(REPLACE(case_rec.d_8_r_2a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.d_8_r_2b,
                           case_rec.d_8_r_3a, --to_timestamp(REPLACE(case_rec.d_8_r_3a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.d_8_r_3b,
                           case_rec.d_8_r_4,
                           case_rec.d_8_r_5,
                           case_rec.d_8_r_6a,
                           case_rec.d_8_r_6b,
                           case_rec.d_8_r_7a,
                           case_rec.d_8_r_7b,
                           case_rec.drug_name_override,
               -- Severe performance problems.  Besides, the MPID should be persisted ad verbatim!
               --NVL
               --(
               --   (
               --      SELECT MED_PROD_ID
               --      FROM   WHODD_C_MED_PROD 
               --      WHERE  DRUG_RECORD_NUM = TO_NUMBER(SUBSTR(CASE_REC.MPID_TARGET_OVERRIDE, 1, 6))
               --      AND    SEQ_NUM1 = TO_NUMBER(SUBSTR(CASE_REC.MPID_TARGET_OVERRIDE, 7, 2))
               --      AND    SEQ_NUM2 = TO_NUMBER(SUBSTR(CASE_REC.MPID_TARGET_OVERRIDE, 9, 3))
               --      AND    ROWNUM = 1
               --   ),
               --   case_rec.MPID_TARGET_OVERRIDE
               --),
                           case_rec.mpid_target_override,
                           case_rec.phpid_target_override,
                           case_rec.migration_drug_term,
                           case_rec.migration_drug_code,
                           case_rec.migration_drug_type,
                           case_rec.d_8_r_1_eu_1_invented_name,
                           case_rec.d_8_r_1_eu_2_scientific_name,
                           case_rec.d_8_r_1_eu_3_trademark_name,
                           case_rec.d_8_r_1_eu_4_strength_name,
                           case_rec.d_8_r_1_eu_5_form_name,
                           v_condition_type_id,
                           case_rec.d_8_r_1_eu_6_container_name,
                           case_rec.d_8_r_1_eu_8_intended_use,
                           case_rec.formulation_freetext_local,
                           case_rec.d_8_r_1_local,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Relevant past drug history block - R3 D.8.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
 
			-------------------------------------------------------------------------------- 

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start GOM_E2BR3_D_8_R_SUBSTANCE-block import. Case ID: ' || l_new_master_id);
        declare
            v_sub_id number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PAT_PAST_DRUG_D_8_R_SUBSTANCE[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            substance_name path '$.SUBSTANCE_NAME',
                            substance_strength_value path '$.SUBSTANCE_STRENGTH_VALUE',
                            substance_strength_unit path '$.SUBSTANCE_STRENGTH_UNIT',
                            subid_version path '$.SUBID_VERSION',
                            subid path '$.SUBID',
                            migration_substance_code path '$.MIGRATION_SUBSTANCE_CODE',
                            migration_substance_term path '$.MIGRATION_SUBSTANCE_TERM',
                            migration_substance_type path '$.MIGRATION_SUBSTANCE_TYPE',
                            subid_target_override path '$.SUBID_TARGET_OVERRIDE',
                            substance_name_override path '$.SUBSTANCE_NAME_OVERRIDE',
                            whodrug_id path '$.WHODRUG_ID',
                            whodrug_version path '$.WHODRUG_VERSION',
                            map_icsr_substance_term_id path '$.MAP_ICSR_SUBSTANCE_TERM_ID'
                        )
                    )
            ) loop
                select
                    min(lk.id)
                into v_sub_id
                from
                    gom_e2br3_d_8_r lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.seq_num, lk.seq_num)
                having
                    count(1) = 1;

                insert into gom_e2br3_d_8_r_substance (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    gom_e2br3_d_8_r_id,
                    subid,
                    subid_version,
                    substance_name,
                    substance_name_override,
                    substance_strength_value,
                    substance_strength_unit,
                    migration_substance_code,
                    migration_substance_term,
                    migration_substance_type,
                    subid_target_override,
                    whodrug_id,
                    whodrug_version,
                    map_icsr_substance_term_id,
                    last_modified_date
                ) values ( gom_e2br3_d_8_r_substance_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           v_sub_id,
                           case_rec.subid,
                           case_rec.subid_version,
                           case_rec.substance_name,
                           case_rec.substance_name_override,
                           case_rec.substance_strength_value,
                           case_rec.substance_strength_unit,
                           case_rec.migration_substance_code,
                           case_rec.migration_substance_term,
                           case_rec.migration_substance_type,
                           case_rec.subid_target_override,
                           case_rec.whodrug_id,
                           case_rec.whodrug_version,
                           case_rec.map_icsr_substance_term_id,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - GOM_E2BR3_D_8_R_SUBSTANCE '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start DEATH_INFO_D_9_2_R-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.DEATH_INFO_D_9_2_R[*]'
                        columns (
                            d_9_2_r_1a path '$.D_9_2_R_1A',
                            d_9_2_r_1b path '$.D_9_2_R_1B',
                            d_9_2_r_2 path '$.D_9_2_R_2',
                            d_9_2_r_localtext path '$."D_9_2_R-LOCALTEXT"',    -- HLP-4254: DKMA Custom fields
                            d_9_2_r_locallang path '$."D_9_2_R-LOCALLANG"',    -- HLP-4254: DKMA Custom fields
                            d_9_2_r_1b_pt_code path '$.D_9_2_R_1B_PT_CODE',     -- HLP-7002
                            d_9_2_r_1b_hlt_code path '$.D_9_2_R_1B_HLT_CODE',    -- HLP-7002
                            d_9_2_r_1b_hlgt_code path '$.D_9_2_R_1B_HLGT_CODE',   -- HLP-7002
                            d_9_2_r_1b_soc_code path '$.D_9_2_R_1B_SOC_CODE',     -- HLP-7002
                            d_9_2_r_2_local path '$.D_9_2_R_2_LOCAL'
                        )
                    )
            ) loop
                insert into gom_e2br3_d_9_2_r (
                    id,
                    master_id,
                    revision,
                    d_9_2_r_1a,
                    d_9_2_r_1b,
                    d_9_2_r_2,
                    d_9_2_r_2_local,   -- HLP-4254: DKMA Custom fields
                    d_9_2_r_locallang,   -- HLP-4254: DKMA Custom fields
                    d_9_2_r_1b_pt_code,
                    d_9_2_r_1b_hlt_code,
                    d_9_2_r_1b_hlgt_code,
                    d_9_2_r_1b_soc_code,
                    last_modified_date
                ) values ( gom_e2br3_d_9_2_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.d_9_2_r_1a,
                           case_rec.d_9_2_r_1b,
                           case_rec.d_9_2_r_2,
                           case_rec.d_9_2_r_2_local,   -- HLP-4254: DKMA Custom fields
                           case_rec.d_9_2_r_locallang,   -- HLP-4254: DKMA Custom fields
                           case_rec.d_9_2_r_1b_pt_code,
                           case_rec.d_9_2_r_1b_hlt_code,
                           case_rec.d_9_2_r_1b_hlgt_code,
                           case_rec.d_9_2_r_1b_soc_code,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Reported cause(s) of death block - R3 D.9.2.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      ------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start AUTOPSY_INFO_D_9_4_R-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.AUTOPSY_INFO_D_9_4_R[*]'
                        columns (
                            d_9_4_r_1a path '$.D_9_4_R_1A',
                            d_9_4_r_1b path '$.D_9_4_R_1B',
                            d_9_4_r_2 path '$.D_9_4_R_2',
                            d_9_4_r_localtext path '$."D_9_4_R-LOCALTEXT"',   -- HLP-4254: DKMA Custom fields
                            d_9_4_r_locallang path '$."D_9_4_R-LOCALLANG"',   -- HLP-4254: DKMA Custom fields
                            d_9_4_r_1b_pt_code path '$.D_9_4_R_1B_PT_CODE',     -- HLP-7002
                            d_9_4_r_1b_hlt_code path '$.D_9_4_R_1B_HLT_CODE',    -- HLP-7002
                            d_9_4_r_1b_hlgt_code path '$.D_9_4_R_1B_HLGT_CODE',   -- HLP-7002
                            d_9_4_r_1b_soc_code path '$.D_9_4_R_1B_SOC_CODE',    -- HLP-7002
                            d_9_4_r_2_local path '$.D_9_4_R_2_LOCAL'
                        )
                    )
            ) loop
                insert into gom_e2br3_d_9_4_r (
                    id,
                    master_id,
                    revision,
                    d_9_4_r_1a,
                    d_9_4_r_1b,
                    d_9_4_r_2,
                    d_9_4_r_2_local,   -- HLP-4254: DKMA Custom fields
                    d_9_4_r_locallang,   -- HLP-4254: DKMA Custom fields
                    d_9_4_r_1b_pt_code,
                    d_9_4_r_1b_hlt_code,
                    d_9_4_r_1b_hlgt_code,
                    d_9_4_r_1b_soc_code,
                    last_modified_date
                ) values ( gom_e2br3_d_9_4_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.d_9_4_r_1a,
                           case_rec.d_9_4_r_1b,
                           case_rec.d_9_4_r_2,
                           case_rec.d_9_4_r_2_local,   -- HLP-4254: DKMA Custom fields
                           case_rec.d_9_4_r_locallang,   -- HLP-4254: DKMA Custom fields
                           case_rec.d_9_4_r_1b_pt_code,
                           case_rec.d_9_4_r_1b_hlt_code,
                           case_rec.d_9_4_r_1b_hlgt_code,
                           case_rec.d_9_4_r_1b_soc_code,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Autopsy-determined cause(s) of death block - R3 D.9.4.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      /*******************************************************D Block ENDS******************************************************************/

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start EVENTS_E-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.EVENTS_E[*]'  -- GOM_E2BR3_E
                        columns (
                            seq_num path '$.EVENT_SEQ_NUM',
                            e_i_1_1a path '$.E_I_1_1A',
                            e_i_1_1b path '$.E_I_1_1B',
                            e_i_1_2 path '$.E_I_1_2',
                            e_i_2_1a path '$.E_I_2_1A',
                            e_i_2_1b path '$.E_I_2_1B',
                            e_i_2_1b_pt_code path '$.E_I_2_1B_PT_CODE',     -- HLP-5528
                            e_i_2_1b_hlt_code path '$.E_I_2_1B_HLT_CODE',    -- HLP-5528
                            e_i_2_1b_hlgt_code path '$.E_I_2_1B_HLGT_CODE',   -- HLP-5528
                            e_i_2_1b_soc_code path '$.E_I_2_1B_SOC_CODE',    -- HLP-5528
                            e_i_3_1 path '$.E_I_3_1',
                            e_i_3_2a path '$.E_I_3_2A',
                            e_i_3_2b path '$.E_I_3_2B',
                            e_i_3_2c path '$.E_I_3_2C',
                            e_i_3_2d path '$.E_I_3_2D',
                            e_i_3_2e path '$.E_I_3_2E',
                            e_i_3_2f path '$.E_I_3_2F',
                            e_i_4 path '$.E_I_4',
                            e_i_5 path '$.E_I_5',
                            e_i_6a path '$.E_I_6A',
                            e_i_6b path '$.E_I_6B',
                            e_i_7 path '$.E_I_7',
                            e_i_8 path '$.E_I_8',
                            e_i_9 path '$.E_I_9',
                            treatment_possible_flag path '$.TREATMENT_POSSIBLE_FLAG', -- DL: Added for MHRA
                            treatment_description_text path '$.TREATMENT_DESCRIPTION_TEXT', -- DL: Added for MHRA 
                            seriousness_mild path '$.SERIOUSNESS_MILD',   -- HLP-3444: Extension for MHRA (RedAnt)
                            seriousness_uncomfortable path '$.SERIOUSNESS_UNCOMFORTABLE',   -- HLP-3444: Extension for MHRA (RedAnt)
                            seriousness_affect_lifestyle path '$.SERIOUSNESS_AFFECT_LIFESTYLE',   -- HLP-3444: Extension for MHRA (RedAnt)
                            e_i_intensity path '$.E_I_INTENSITY',   -- lost --> Version 4, Peter Stroyer Pallesen, 30-Dec-2020: Added E_I_INTENSITY, updated g_k_2_5 logic (CSSERVICE-134520) --> Added back 20-Jul-2023 SB
                            e_i_onset_latency path '$.E_I_ONSET_LATENCY',
                            is_infection path '$.IS_INFECTION',
                            sort_order path '$.SORT_ORDER',  -- NUMBER
                            dev_corona_confirmed_flag path '$.DEV_CORONA_CONFIRMED_FLAG',
                    --DEV_IMDRF_CODE_MISSING              PATH '$.DEV_IMDRF_CODE_MISSING',
                            e_i_1_2_local path '$.E_I_1_2_LOCAL',
                            e_i_intensity_local path '$.E_I_INTENSITY_LOCAL',
                            e_i_onset_latency_local path '$.E_I_ONSET_LATENCY_LOCAL',
                            sequelae_freetext_local path '$.SEQUELAE_FREETEXT_LOCAL',
                            treatment_description_text_local path '$.TREATMENT_DESCRIPTION_TEXT_LOCAL',
                            dev_breast_capsulectomy_flag path '$.DEV_BREAST_CAPSULECTOMY_FLAG',
                            dev_covid_test_confirmed_flag path '$.DEV_COVID_TEST_CONFIRMED_FLAG',
                            dev_covid_test_details path '$.DEV_COVID_TEST_DETAILS',
                            dev_event_procedure_type path '$.DEV_EVENT_PROCEDURE_TYPE',
                            dev_incident_classification path '$.DEV_INCIDENT_CLASSIFICATION',
                            dev_malfunction_flag path '$.DEV_MALFUNCTION_FLAG',
                            dev_mw_report_type path '$.DEV_MW_REPORT_TYPE',
                            dev_receipt_date path '$.DEV_RECEIPT_DATE',
                            dev_remedial_action path '$.DEV_REMEDIAL_ACTION',
                    --DEV_REMEDIAL_ACTION_HCF             PATH '$.DEV_REMEDIAL_ACTION_HCF',
                            dev_seriousness_flag path '$.DEV_SERIOUSNESS_FLAG',
                            dev_summary_count path '$.DEV_SUMMARY_COUNT',
                            dev_summary_flag path '$.DEV_SUMMARY_FLAG',
                            dev_adv_event_flag path '$.DEV_ADV_EVENT_FLAG',
                            dev_event_desc path '$.DEV_EVENT_DESC',
                            dev_injury_status path '$.DEV_INJURY_STATUS',
                            dev_event_desc_local path '$.DEV_EVENT_DESC_LOCAL',
                            fda_e_i_3_2h path '$.FDA_E_I_3_2H'
                        )
                    )
            ) loop
                v_new_event_id := gom_e2br3_e_seq.nextval;  
 
--            v_dev_receipt_date

                insert into gom_e2br3_e (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    e_i_1_1a,
                    e_i_1_1b,
                    e_i_1_2,
                    e_i_2_1a,
                    e_i_2_1b,
                    e_i_2_1b_pt_code,   -- HLP-5528
                    e_i_2_1b_hlt_code,   -- HLP-5528
                    e_i_2_1b_hlgt_code,   -- HLP-5528
                    e_i_2_1b_soc_code,   -- HLP-5528
                    e_i_3_1,
                    e_i_3_2a,
                    e_i_3_2b,
                    e_i_3_2c,
                    e_i_4,
                    e_i_5,
                    e_i_6a,
                    e_i_6b,
                    e_i_7,
                    e_i_8,
                    e_i_3_2d,
                    e_i_3_2e,
                    e_i_3_2f,
                    e_i_9,
                    treatment_possible_flag,        -- DL: Added for MHRA 
                    treatment_description_text,     -- DL: Added for MHRA
                    seriousnessmild,                -- HLP-3444: Extension for MHRA (RedAnt)
                    seriousnessuncomfortable,       -- HLP-3444: Extension for MHRA (RedAnt)
                    seriousnessaffectlifestyle,     -- HLP-3444: Extension for MHRA (RedAnt) 
                    e_i_intensity,                  -- lost --> Version 4, Peter Stroyer Pallesen, 30-Dec-2020: Added E_I_INTENSITY, updated g_k_2_5 logic (CSSERVICE-134520) --> Added back 20-Jul-2023 SB
                    is_infection,
                    sort_order,
                    dev_corona_confirmed_flag,
               --DEV_IMDRF_CODE_MISSING,
--               E_I_1_2_LOCAL,
                    e_i_intensity_local,
                    e_i_onset_latency_local,
                    sequelae_freetext_local,
                    treatment_description_text_local,
                    last_modified_date,
                    e_i_onset_latency,
                    dev_breast_capsulectomy_flag,
                    dev_covid_test_confirmed_flag,
                    dev_covid_test_details,
                    dev_event_procedure_type,
                    dev_incident_classification,
                    dev_malfunction_flag,
                    dev_mw_report_type,
                    dev_receipt_date,
                    dev_remedial_action,
                --DEV_REMEDIAL_ACTION_HCF,
                    dev_seriousness_flag,
                    dev_summary_count,
                    dev_summary_flag,
                    dev_adv_event_flag,
                    dev_event_desc,
                    dev_event_desc_local,
                    dev_injury_status,
                    auto_calc_yes_no,
                    hosp_auto_calc_yes_no,
                    fda_e_i_3_2h
                ) values ( v_new_event_id,                                     -- ID,                                                                                        
                           l_new_master_id,                                    -- MASTER_ID, 
                           l_revision,                                         -- REVISION, 
                           case_rec.seq_num,                                   -- SEQ_NUM,  NUMBER -- DL: Added missing 
                           case_rec.e_i_1_1a,                                  -- E_I_1_1A, 
                           case
                               when length(case_rec.e_i_1_1b) = 3 then 
                  /* Convert to HALO format (2-char iso codes) */
                                   nvl((
                                       select
                                           lv_charval1
                                       from
                                           gom_lv
                                       where
                                               lv_refid = 521
                                           and(upper(lv_charval3) = upper(case_rec.e_i_1_1b)
                                               or upper(lv_charval4) = upper(case_rec.e_i_1_1b))
                                           and rownum = 1
                                   ),
                                       case_rec.e_i_1_1b)
                               else  
                  /* Assume iso 2-char is already provided */
                                   case_rec.e_i_1_1b
                           end,
 
               -- If we only have the local reported in english is available and reported is not, then use local language as reported 
                           case
                               when case_rec.e_i_1_1a is not null
                                    and lower(case_rec.e_i_1_1b) in ( 'en', 'eng' )
                                    and case_rec.e_i_1_2 is null then
                                   case_rec.e_i_1_1a
                               else
                                   case_rec.e_i_1_2
                           end,                                                -- E_I_1_2,
                           case_rec.e_i_2_1a,                                  -- E_I_2_1A, 
                           case_rec.e_i_2_1b,                                  -- E_I_2_1B, NUMBER 
                           case_rec.e_i_2_1b_pt_code,                          -- E_I_2_1B_PT_CODE,     -- HLP-5528
                           case_rec.e_i_2_1b_hlt_code,                         -- E_I_2_1B_HLT_CODE,    -- HLP-5528
                           case_rec.e_i_2_1b_hlgt_code,                        -- E_I_2_1B_HLGT_CODE,   -- HLP-5528
                           case_rec.e_i_2_1b_soc_code,                         -- E_I_2_1B_SOC_CODE,    -- HLP-5528
                           case_rec.e_i_3_1,                                   -- E_I_3_1, NUMBER
                           case_rec.e_i_3_2a,                                  -- E_I_3_2A,   -- HLP-7133
                           case_rec.e_i_3_2b,                                  -- E_I_3_2B,   -- HLP-7133
                           case_rec.e_i_3_2c,                                  -- E_I_3_2C,   -- HLP-7133
                           case_rec.e_i_4,                                     -- E_I_4, 
                           case_rec.e_i_5,                                     -- E_I_5, 
                           case_rec.e_i_6a,                                    -- E_I_6A, NUMBER
                           case_rec.e_i_6b,                                    -- E_I_6B, 
                           case_rec.e_i_7,                                     -- E_I_7, NUMBER
                           case_rec.e_i_8,                                     -- E_I_8, 
                           case_rec.e_i_3_2d,                                  -- E_I_3_2D,   -- HLP-7133
                           case_rec.e_i_3_2e,                                  -- E_I_3_2E,   -- HLP-7133
                           case_rec.e_i_3_2f,                                  -- E_I_3_2F,   -- HLP-7133
                           case_rec.e_i_9,                                     -- E_I_9, 
                           get_boolean_id(case_rec.treatment_possible_flag),  -- DL: Added for MHRA         -- TREATMENT_POSSIBLE_FLAG,   -- DL: Added for MHRA 
                           case_rec.treatment_description_text,                -- DL: Added for MHRA       -- TREATMENT_DESCRIPTION_TEXT, -- DL: Added for MHRA
                           case_rec.seriousness_mild,                          -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.seriousness_uncomfortable,                 -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.seriousness_affect_lifestyle,              -- HLP-3444: Extension for MHRA (RedAnt)  
                           case_rec.e_i_intensity,                             -- lost --> Version 4, Peter Stroyer Pallesen, 30-Dec-2020: Added E_I_INTENSITY, updated g_k_2_5 logic (CSSERVICE-134520) --> Added back 20-Jul-2023 SB
                           case_rec.is_infection,
                           case_rec.sort_order,                                -- SORT_ORDER  NUMBER
                           case_rec.dev_corona_confirmed_flag,
               --case_rec.DEV_IMDRF_CODE_MISSING,
--               case_rec.E_I_1_2_LOCAL,
                           case_rec.e_i_intensity_local,
                           case_rec.e_i_onset_latency_local,
                           case_rec.sequelae_freetext_local,
                           case_rec.treatment_description_text_local,
                           current_timestamp,
                           case_rec.e_i_onset_latency,
                           case_rec.dev_breast_capsulectomy_flag,
                           case_rec.dev_covid_test_confirmed_flag,
                           case_rec.dev_covid_test_details,
                           case_rec.dev_event_procedure_type,
                           case_rec.dev_incident_classification,
                           case_rec.dev_malfunction_flag,
                           case_rec.dev_mw_report_type,
                           case_rec.dev_receipt_date,
                           case_rec.dev_remedial_action,
                --case_rec.DEV_REMEDIAL_ACTION_HCF,
                           case_rec.dev_seriousness_flag,
                           case_rec.dev_summary_count,
                           case_rec.dev_summary_flag,
                           case_rec.dev_adv_event_flag,
                           case_rec.dev_event_desc,
                           case_rec.dev_event_desc_local,
                           case_rec.dev_injury_status,
                           0, --AUTO_CALC_YES_NO
                           0, --HOSP_AUTO_CALC_YES_NO
                           case_rec.fda_e_i_3_2h ) returning e_i_1_1b into l_e_i_1_1b -- GK, HLP-12035
                           ;
            
            -- GK, HLP-12035
                update gom_process_master
                set
                    local_language_code = nvl(local_language_code, l_e_i_1_1b), -- two-letter code already
                    master_title = nvl(master_title, l_master_title),
                    master_type = nvl(master_type, l_type_id)
                where
                        master_id = l_new_master_id
                    and revision = l_revision;              
 
 
            -------------------------------------------------------------------------------- 
            -- DL: Process Custom Fields section as key/value pairs 
                declare
                    v_obj_json     json_object_t;
                    v_col_obj_keys json_key_list;
                    v_key          varchar2(4000 char);
                    v_value        varchar2(4000 char);
                begin
                    v_obj_json := json_object_t(l_json_text);
                    v_obj_json := v_obj_json.get_object('CUSTOM');
                    if v_obj_json is not null then
                        v_col_obj_keys := v_obj_json.get_keys();
                        log_debug('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'E-block custom tag import, Processing '
                                  || to_char(v_col_obj_keys.count)
                                  || ' custom keys in collection...');
                        for i in 1..v_col_obj_keys.count loop
                            v_key := trim(v_col_obj_keys(i));
                            v_value := trim(v_obj_json.get_string(v_col_obj_keys(i)));
                  --HALO_DB_LOGGER.WRITE_LOG ('ICSR', 'HALO', NULL, 'ICSR_IMPORT_XML', 1, 'Processing Key: ' || v_key || ', Value: ' || v_value || '...');
                            if
                                ( v_key is not null )
                                and ( v_value is not null )
                            then
                                insert into adr_reaction_field (
                                    adr_reaction_field_id,
                                    adr_reaction_id,
                                    field_name,
                                    field_value,
                                    last_modified_date
                                ) values ( seq_adr_reaction_field_pk.nextval,
                                           v_new_event_id,
                                           v_key,
                                           v_value,
                                           current_timestamp );

                            end if;

                        end loop;

                    end if;

                exception
                    when others then
                        errorstring := errorstring
                                       || chr(10)
                                       || ' HALO R3 tables - Custom tags '
                                       || substr(sqlerrm, 1, 1000);

                        log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                  'Case ID: '
                                  || l_new_master_id
                                  || '. '
                                  || errorstring
                                  || ' Exception: '
                                  || sqlerrm
                                  || chr(13)
                                  || chr(10)
                                  || dbms_utility.format_error_backtrace());

                end; 
            -------------------------------------------------------------------------------- 
            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Reaction(s)/Event(s) block - R3 E '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------------------------------------- 

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start E_X_REFERENCES-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.E_X_REFERENCES[*]'  -- GOM_E2BR3_E_X_REFERENCES
                        columns (
                            ref_type path '$.REF_TYPE',
                            ref_value path '$.REF_VALUE'
                        )
                    )
            ) loop
                insert into gom_e2br3_e_x_references (
                    gom_e2br3_e_x_references_id,
                    master_id,
                    revision,
                    ref_type,
                    ref_value,
                    last_modified_date
                ) values ( seq_gom_e2br3_e_x_refs_pk.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.ref_type,
                           case_rec.ref_value,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - GOM_E2BR3_E_X_REFERENCES '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;
 
 
            -------------------------------------------------------------------------------- 
 
 
      /*******************************************F Block********************************************************/
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start LAB_F_R-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.LAB_F_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            f_r_1 path '$.F_R_1',
                            f_r_2_1 path '$.F_R_2_1',
                            f_r_2_2a path '$.F_R_2_2A',
                            f_r_2_2b path '$.F_R_2_2B',
                            f_r_3_1 path '$.F_R_3_1',
                            f_r_3_2 path '$.F_R_3_2',
                            f_r_3_3 path '$.F_R_3_3',
                            f_r_3_4 path '$.F_R_3_4',
                            f_r_4 path '$.F_R_4',
                            f_r_4_unit path '$.F_R_4_UNIT',  -- HLP-6312
                            f_r_5 path '$.F_R_5',
                            f_r_5_unit path '$.F_R_5_UNIT',   -- HLP-6312
                            f_r_6 path '$.F_R_6',
                            f_r_7 path '$.F_R_7',
                            f_r_2_1_local path '$.INCIDENT_TEST_NAME_LOCAL',
                            f_r_3_4_local path '$.INCIDENT_TEST_RESULT_DESCRIPTION_LOCAL',
                            f_r_6_local path '$.INCIDENT_TEST_COMMENT_LOCAL',
                            f_r_2_2b_hlgt_code path '$.F_R_2_2B_HLGT_CODE',
                            f_r_2_2b_hlt_code path '$.F_R_2_2B_HLT_CODE',
                            f_r_2_2b_pt_code path '$.F_R_2_2B_PT_CODE',
                            f_r_2_2b_soc_code path '$.F_R_2_2B_SOC_CODE'
                        )
                    )
            ) loop
                begin
                    select
                        xmltyp
                    into l_icsr_ver
                    from
                        (
                            select
                                *
                            from
                                json_table ( l_json_text, '$.icsrFile[*]'
                                    columns (
                                        xmltyp path '$.xmlType'
                                    )
                                )
                        );

                    select
                        1
                    into l_check
                    from
                        dual
                    where
                        upper(case_rec.f_r_3_3) not in (
                            select
                                upper(code)
                            from
                                gom_ucum_units
                            where
                                labtest_unit = 1
                        );

                    if
                        l_icsr_ver = 'r2'
                        and l_check = 1
                    then
                        case_rec.f_r_3_4 := case_rec.f_r_3_2
                                            || ' '
                                            || case_rec.f_r_3_3;
                        case_rec.f_r_3_2 := null;
                        case_rec.f_r_3_3 := null;
                    end if;

                exception
                    when no_data_found then
                        null;
                end;

                insert into gom_e2br3_f_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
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
                    f_r_2_1_local,
                    f_r_3_4_local,
                    f_r_6_local,
                    f_r_2_2b_hlgt_code,
                    f_r_2_2b_hlt_code,
                    f_r_2_2b_pt_code,
                    f_r_2_2b_soc_code,
                    last_modified_date
                ) values ( gom_e2br3_f_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.f_r_1,
                           case_rec.f_r_2_1,
                           case_rec.f_r_2_2a,
                           case_rec.f_r_2_2b,
                           case_rec.f_r_3_1,
                           case_rec.f_r_3_2,
                           case_rec.f_r_3_3,
                           case_rec.f_r_3_4,
                           case_rec.f_r_4,
                           decode(case_rec.f_r_4, null, null, case_rec.f_r_3_3), --HLP-8618
                           case_rec.f_r_5,
                           decode(case_rec.f_r_5, null, null, case_rec.f_r_3_3), --HLP-8618
                           case_rec.f_r_6,
                           case_rec.f_r_7,
                           case_rec.f_r_2_1_local,
                           case_rec.f_r_3_4_local,
                           case_rec.f_r_6_local,
                           case_rec.f_r_2_2b_hlgt_code,
                           case_rec.f_r_2_2b_hlt_code,
                           case_rec.f_r_2_2b_pt_code,
                           case_rec.f_r_2_2b_soc_code,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Results of tests and procedures block - R3 F.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      /*******************************************G Block********************************************************/
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PRODUCT_G_K-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PRODUCT_G_K[*]'
                        columns (
                            seq_num path '$.PRODUCT_SEQ_NUM',
                            product_type path '$.PRODUCT_TYPE',
                            g_k_1 path '$.G_K_1',
                            g_k_2_2 path '$.G_K_2_2',
                            g_k_2_1_1a path '$.G_K_2_1_1A',
                            g_k_2_1_1b path '$.G_K_2_1_1B',
                            g_k_2_1_2a path '$.G_K_2_1_2A',
                            g_k_2_1_2b path '$.G_K_2_1_2B',
                            g_k_2_4 path '$.G_K_2_4',
                            g_k_2_5 path '$.G_K_2_5',
                            g_k_3_1 path '$.G_K_3_1',
                            g_k_3_2 path '$.G_K_3_2',
                            g_k_3_3 path '$.G_K_3_3',
                            g_k_5a path '$.G_K_5A',
                            g_k_5b path '$.G_K_5B',
                            g_k_6a path '$.G_K_6A',
                            g_k_6b path '$.G_K_6B',
                            g_k_8 path '$.G_K_8',
                            g_k_11 path '$.G_K_11',
                            uni_prod_id path '$.UNI_PROD_ID', 
                  -- MHRA Custom fields at Drug level 
                            acute_flag path '$.ACUTE_FLAG', -- DL: Added for MHRA
                            bioavailability_flag path '$.BIOAVAILABILITY_FLAG', -- DL: Added for MHRA 
                            black_triangle_flag path '$.BLACK_TRIANGLE_FLAG', -- DL: Added for MHRA
                            bt_assessor_flag path '$.BT_ASSESSOR_FLAG', -- DL: Added for MHRA
                            controlled_release_flag path '$.CONTROLLED_RELEASE_FLAG', -- DL: Added for MHRA  -- NUMBER 
                            sort_order path '$.SORT_ORDER',
                            drug_name_override path '$.DRUG_NAME_OVERRIDE',
                            mpid_target_override path '$.MPID_TARGET_OVERRIDE',
                            phpid_target_override path '$.PHPID_TARGET_OVERRIDE',
                            migration_drug_term path '$.MIGRATION_DRUG_TERM',
                            migration_drug_code path '$.MIGRATION_DRUG_CODE',
                            migration_drug_type path '$.MIGRATION_DRUG_TYPE',
                            drug_source path '$.DRUG_SOURCE',   -- HLP-3444: Extension for MHRA (RedAnt)
                            drug_source_text path '$.DRUG_SOURCE_TEXT',   -- HLP-3444: Extension for MHRA (RedAnt)
                            g_k_2_2_eu_1_invented_name path '$."G_K_2_2_EU_1_INVENTED_NAME"',
                            g_k_2_2_eu_2_scientific_name path '$."G_K_2_2_EU_2_SCIENTIFIC_NAME"',
                            g_k_2_2_eu_3_trademark_name path '$."G_K_2_2_EU_3_TRADEMARK_NAME"',
                            g_k_2_2_eu_4_strength_name path '$."G_K_2_2_EU_4_STRENGTH_NAME"',
                            g_k_2_2_eu_5_form_name path '$."G_K_2_2_EU_5_FORM_NAME"',
                            whodrug_id path '$.WHODRUG_ID',
                            drugsourcetext_local path '$.DRUGSOURCETEXT_LOCAL',
                            formulation_freetext_local path '$.FORMULATION_FREETEXT_LOCAL',
                            g_k_11_local path '$.G_K_11_LOCAL',
                            g_k_2_2_local path '$.G_K_2_2_LOCAL',
                            g_k_3_3_local path '$.G_K_3_3_LOCAL',
                            fda_g_k_1_a path '$.FDA_G_K_1_A',
                            fda_g_k_10a path '$.FDA_G_K_10A'
                        )
                    )
            ) loop 
            -- Also inserts new row into GOM_E2BR3_G_K on record creation
                insert into gom_e2br3_g_k (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    g_k_1,
                    g_k_2_2,
                    g_k_2_1_1a,
                    g_k_2_1_1b,
                    g_k_2_1_2a,
                    g_k_2_1_2b,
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
                    g_k_11,
                    product_type,
                    acute_flag,          -- DL: Added for MHRA 
                    bioavailability_flag, -- DL: Added for MHRA 
                    black_triangle_flag, -- DL: Added for MHRA 
                    bt_assessor_flag,    -- DL: Added for MHRA 
                    controlled_release_flag, -- DL: Added for MHRA 
                    sort_order,
                    drug_name_override,
                    mpid_target_override,
                    phpid_target_override,
                    migration_drug_term,
                    migration_drug_code,
                    migration_drug_type,
                    drugsource,   -- HLP-3444: Extension for MHRA (RedAnt)
                    drugsourcetext,   -- HLP-3444: Extension for MHRA (RedAnt)
                    g_k_2_2_eu_1_invented_name,
                    g_k_2_2_eu_2_scientific_name,
                    g_k_2_2_eu_3_trademark_name,
                    g_k_2_2_eu_4_strength_name,
                    g_k_2_2_eu_5_form_name,
                    whodrug_id,
                    drugsourcetext_local,
                    formulation_freetext_local,
                    g_k_11_local,
                    g_k_2_2_local,
                    g_k_3_3_local,
                    last_modified_date,
                    fda_g_k_1_a,
                    fda_g_k_10a
                ) values ( gom_e2br3_g_k_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           nvl(case_rec.seq_num,
                               (
                               select
                                   nvl(
                                       max(seq_num),
                                       0
                                   ) + 1
                               from
                                   gom_e2br3_g_k
                               where
                                       master_id = l_new_master_id
                                   and revision = l_revision
                           )),   -- DL: Added missing 
                           case_rec.g_k_1,
                           case_rec.g_k_2_2,
                           case_rec.g_k_2_1_1a, --to_timestamp(REPLACE(case_rec.g_k_2_1_1a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.g_k_2_1_1b,
                           case_rec.g_k_2_1_2a, --to_timestamp(REPLACE(case_rec.g_k_2_1_2a,'T',' '),'YYYY-MM-DD HH24:MI:SS'), 
                           case_rec.g_k_2_1_2b,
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
                           case_rec.g_k_11,
                           nvl(case_rec.product_type, 1),
                           get_boolean_id(case_rec.acute_flag),               -- DL: Added for MHRA 
                           get_boolean_id(case_rec.bioavailability_flag),     -- DL: Added for MHRA 
                           get_boolean_id(case_rec.black_triangle_flag),      -- DL: Added for MHRA 
                           get_boolean_id(case_rec.bt_assessor_flag),         -- DL: Added for MHRA 
                           get_boolean_id(case_rec.controlled_release_flag),   -- DL: Added for MHRA 
                           nvl(case_rec.sort_order,
                               (
                               select
                                   nvl(
                                       max(sort_order),
                                       0
                                   ) + 1
                               from
                                   gom_e2br3_g_k
                               where
                                       master_id = l_new_master_id
                                   and revision = l_revision
                           )),   -- DL: Added missing 
                           nvl(case_rec.drug_name_override, case_rec.uni_prod_id),
               /* get MPID override field - this is only allowed for concomittants - for suspects we always re-code according to HALOs internal logic (it is only possible to override the Drug name */
                           case
                               when case_rec.g_k_1 = 2 then
                                   nvl((
                                       select
                                           med_prod_id
                                       from
                                           whodd_c_med_prod
                                       where
                                               to_char(drug_record_num) = substr(case_rec.mpid_target_override, 1, 6)
                                           and seq_num1 = substr(case_rec.mpid_target_override, 7, 2)
                                           and seq_num2 = substr(case_rec.mpid_target_override, 9, 3)
                                           and rownum = 1
                                   ),
                                       case_rec.mpid_target_override)
                               else
                                   null
                           end,
                           case_rec.phpid_target_override,
                           case_rec.migration_drug_term,
                           case_rec.migration_drug_code,
                           case_rec.migration_drug_type,
                           case_rec.drug_source,   -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.drug_source_text,   -- HLP-3444: Extension for MHRA (RedAnt)
                           case_rec.g_k_2_2_eu_1_invented_name,
                           case_rec.g_k_2_2_eu_2_scientific_name,
                           case_rec.g_k_2_2_eu_3_trademark_name,
                           case_rec.g_k_2_2_eu_4_strength_name,
                           case_rec.g_k_2_2_eu_5_form_name,
                           case_rec.whodrug_id,
                           case_rec.drugsourcetext_local,
                           case_rec.formulation_freetext_local,
                           case_rec.g_k_11_local,
                           case_rec.g_k_2_2_local,
                           case_rec.g_k_3_3_local,
                           current_timestamp,
                           case_rec.fda_g_k_1_a,
                           case_rec.fda_g_k_10a );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Drug(s) information block - R3 G.k '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      --------------------------------------------------------------------------------
 
      -- These are the tag names on the Export side from ICSR_EXPORT_JSON:
      --
      --   'G_K_4_R_9_1-PHARM_FORM_TEXT' VALUE D.G_K_4_R_9_1,
      --   'G_K_4_R_9_2A-PHARM_FORM_VERSION' VALUE D.G_K_4_R_9_2A,   -- WAS MISSING
      --   'G_K_4_R_9_2B-PHARM_FORM_CODE' VALUE D.G_K_4_R_9_2B,   -- WAS MISSING
      --   'G_K_4_R_10_1-ADMIN_ROUTE_TEXT' VALUE D.G_K_4_R_10_1,
      --   --'G_K_4_R_10_1_CODELIST' VALUE to_char(D.G_K_4_R_10_1_CODELIST,  --NOT IN ICH
      --   'G_K_4_R_10_2A-ADMIN_ROUTE_VERSION' VALUE D.G_K_4_R_10_2A,  -- G.k.4.r.10.2a   -- WAS MISSING
      --   'G_K_4_R_10_2B-ADMIN_ROUTE_CODE' VALUE D.G_K_4_R_10_2B,  -- G.k.4.r.10.2b   -- WAS MISSING
      --   'G_K_4_R_11_1-PARENT_ADMIN_ROUTE_TEXT' VALUE D.G_K_4_R_11_1,
      --   --'G_K_4_R_11_1_CODELIST' VALUE to_char(D.G_K_4_R_11_1_CODELIST),  --NOT IN ICH
      --   'G_K_4_R_11_2A-PARENT_ADMIN_ROUTE_VERSION' VALUE D.G_K_4_R_11_2A,   -- G.k.4.r.11.2a   -- WAS MISSING
      --   'G_K_4_R_11_2B-PARENT_ADMIN_ROUTE_CODE' VALUE D.G_K_4_R_11_2B,   -- G.k.4.r.11.2b   -- WAS MISSING
      --   --'FREQUENCY_B_4_K_5_3' VALUE to_char(D.FREQUENCY_B_4_K_5_3),  --NOT IN ICH

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PRODUCT_DOSE_G_K_4-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug         number;
            v_expiration_date date;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PRODUCT_DOSE_G_K_4[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            g_k_4_r_1a path '$.G_K_4_R_1A',
                            g_k_4_r_1b path '$.G_K_4_R_1B',
                            frequency_b_4_k_5_3 path '$.FREQUENCY_B_4_K_5_3',
                            g_k_4_r_2 path '$.G_K_4_R_2',
                            g_k_4_r_3 path '$.G_K_4_R_3',
                            g_k_4_r_4 path '$.G_K_4_R_4',
                            g_k_4_r_5 path '$.G_K_4_R_5',
                            g_k_4_r_6a path '$.G_K_4_R_6A',
                            g_k_4_r_6b path '$.G_K_4_R_6B',
                            g_k_4_r_7 path '$.G_K_4_R_7',
                            g_k_4_r_8 path '$.G_K_4_R_8',
                            g_k_4_r_9_1 path '$.G_K_4_R_9_1',             -- Pharm Form term Text (to be coded)
                            g_k_4_r_9_1_codelist path '$.G_K_4_R_9_1_CODELIST',    -- Pharm Form Halo FK (internal code)
                            g_k_4_r_9_2a path '$.G_K_4_R_9_2A',            -- Pharm Form term Version Date/Number           HLP_4382: Added missing ICH fields
                            g_k_4_r_9_2b path '$.G_K_4_R_9_2B',            -- Pharm Form term Code (EDQM?)                  HLP_4382: Added missing ICH fields
                            g_k_4_r_10_1 path '$.G_K_4_R_10_1',            -- Admin Route term Text (to be coded)
                            g_k_4_r_10_1_codelist path '$.G_K_4_R_10_1_CODELIST',   -- Admin Route Halo FK (internal code)
                            g_k_4_r_10_2a path '$.G_K_4_R_10_2A',           -- Admin Route Version Date/Number               HLP_4382: Added missing ICH fields
                            g_k_4_r_10_2b path '$.G_K_4_R_10_2B',           -- Admin Route term Code (EDQM?)                 HLP_4382: Added missing ICH fields
                            g_k_4_r_11_1 path '$.G_K_4_R_11_1',            -- Parent Admin Route term Text (to be coded)
                            g_k_4_r_11_1_codelist path '$.G_K_4_R_11_1_CODELIST',   -- Parent Admin Route Halo FK (internal code)
                            g_k_4_r_11_2a path '$.G_K_4_R_11_2A',           -- Parent Admin Route Version Date/Number        HLP_4382: Added missing ICH fields
                            g_k_4_r_11_2b path '$.G_K_4_R_11_2B',           -- Parent Admin Route term Code (EDQM?)          HLP_4382: Added missing ICH fields
                            expiration_date path '$.EXPIRATION_DATE',
                            g_k_4_r_9_1_local path '$.G_K_4_R_9_1_LOCAL',
                            g_k_4_r_10_1_local path '$.G_K_4_R_10_1_LOCAL',
                            g_k_4_r_7_local path '$.G_K_4_R_7_LOCAL',
                            g_k_4_r_8_local path '$.G_K_4_R_8_LOCAL',
                            g_k_4_r_11_1_local path '$.G_K_4_R_11_1_LOCAL',
                            daily_dosage path '$.DAILY_DOSAGE'
                        )
                    )
            ) loop
                l_adminroute := null;
                l_adminroute_name := null;
                l_adminroute_edqm := null;
                l_parentadminroute := null;
                l_pharmform := null;
                l_pharmform_name := null;
                l_pharmform_edqm := null;
 
            -- Decode Pharm Form
                if case_rec.g_k_4_r_9_2b is not null then
               -- Use code
                    begin
                        select
                            lk.mpd_st_pharm_form_id,
                            lk.pharm_form_name,
                            lk.sender_local_code
                        into
                            l_pharmform,
                            l_pharmform_name,
                            l_pharmform_edqm
                        from
                                 mpd_st_pharm_form lk
                            join mpd_st_source src on lk.mpd_st_source_id = src.mpd_st_source_id
                        where
                            lk.replaced_date is null
                            and lk.nullified_date is null
                            and src.sender_local_code = 'EDQM'
                            and upper(lk.sender_local_code) = upper(case_rec.g_k_4_r_9_2b);

                    exception
                        when others then
                            l_pharmform := null;
                            l_pharmform_name := case_rec.g_k_4_r_9_1;
                            l_pharmform_edqm := case_rec.g_k_4_r_9_2b;
                    end;
                elsif
                    case_rec.g_k_4_r_9_2b is null
                    and case_rec.g_k_4_r_9_1 is not null
                then
               -- Try to find an EDQM code from the free-text value
                    begin
                        select
                            lk.mpd_st_pharm_form_id,
                            lk.pharm_form_name,
                            lk.sender_local_code
                        into
                            l_pharmform,
                            l_pharmform_name,
                            l_pharmform_edqm
                        from
                                 mpd_st_pharm_form lk
                            join mpd_st_source src on lk.mpd_st_source_id = src.mpd_st_source_id
                        where
                            lk.replaced_date is null
                            and lk.nullified_date is null
                            and src.sender_local_code = 'EDQM'
                            and upper(lk.pharm_form_name) = upper(case_rec.g_k_4_r_9_1);

                    exception
                        when others then
                            l_pharmform := null;
                            l_pharmform_name := case_rec.g_k_4_r_9_1;
                            l_pharmform_edqm := null;
                    end;
                end if;
 
            -- Decode Admin Route
                if case_rec.g_k_4_r_10_2b is not null then
               -- Use code
                    begin
                        select
                            lk.mpd_st_admin_route_id,
                            lk.admin_route_name,
                            lk.sender_local_code
                        into
                            l_adminroute,
                            l_adminroute_name,
                            l_adminroute_edqm
                        from
                                 mpd_st_admin_route lk
                            join mpd_st_source src on lk.mpd_st_source_id = src.mpd_st_source_id
                        where
                            lk.replaced_date is null
                            and lk.nullified_date is null
                            and src.sender_local_code = 'EDQM'
                            and upper(lk.sender_local_code) = upper(case_rec.g_k_4_r_10_2b);

                    exception
                        when others then
                            l_adminroute := null;
                            l_adminroute_name := case_rec.g_k_4_r_10_1;
                            l_adminroute_edqm := case_rec.g_k_4_r_10_2b;
                    end;
                elsif
                    case_rec.g_k_4_r_10_2b is null
                    and case_rec.g_k_4_r_10_1 is not null
                then
               -- Try to find an EDQM code from the free-text value
                    begin
                        select
                            lk.mpd_st_admin_route_id,
                            lk.admin_route_name,
                            lk.sender_local_code
                        into
                            l_adminroute,
                            l_adminroute_name,
                            l_adminroute_edqm
                        from
                                 mpd_st_admin_route lk
                            join mpd_st_source src on lk.mpd_st_source_id = src.mpd_st_source_id
                        where
                            lk.replaced_date is null
                            and lk.nullified_date is null
                            and src.sender_local_code = 'EDQM'
                            and upper(lk.admin_route_name) = upper(case_rec.g_k_4_r_10_1);

                    exception
                        when others then
                            l_adminroute := null;
                            l_adminroute_name := case_rec.g_k_4_r_10_1;
                            l_adminroute_edqm := null;
                    end;
                end if;
 
            -- Map admin routes codes if we received an ICH code
                if
                    case_rec.g_k_4_r_11_1_codelist is not null
                    and length(to_char(case_rec.g_k_4_r_11_1_codelist)) < 4
                then
                    begin
                  -- EDQM is the main list - other code systems are linked as child systems
                        select
                            parent_st_admin_route_id
                        into l_parentadminroute
                        from
                            vw_st_admin_route
                        where
                                source_name_slc = 'ICH'
                            and trim(leading '0' from admin_route_name) = trim(leading '0' from to_char(case_rec.g_k_4_r_11_1_codelist
                            ));

                    exception
                        when others then
                            l_parentadminroute := case_rec.g_k_4_r_11_1_codelist; -- We assume EDQM codes if ICH codes are not found
                            log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                      'failed to decode '
                                      || case_rec.g_k_4_r_11_1_codelist
                                      || ' Exception: '
                                      || sqlerrm
                                      || chr(13)
                                      || chr(10)
                                      || dbms_utility.format_error_backtrace());

                    end;
                elsif
                    case_rec.g_k_4_r_11_1_codelist is null
                    and case_rec.g_k_4_r_11_1 is not null
                then
               -- Try to find an EDQM code from the free-text value
                    begin
                        select
                            mpd_st_source_id
                        into l_parentadminroute
                        from
                            vw_st_admin_route
                        where
                                source_name_slc = 'EDQM'
                            and upper(admin_route_name) = upper(case_rec.g_k_4_r_11_1);

                    exception
                        when others then
                            l_parentadminroute := null;
                    end;
                end if;
 
            -- Get the Drug FK
            -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
            -- But if more than one Drug, let it crash!
                select
                    min(lk.id)
                into v_fk_drug
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.product_seq_num, lk.seq_num)
                having
                    count(1) = 1;

                v_expiration_date := to_date ( to_date(case_rec.expiration_date, 'YYYY-MM-DD"T"HH24:MI:SS'), 'DD-MM-YYYY' );
                insert into gom_e2br3_g_k_4_r (
                    id,
                    seq_num,
                    product_id,
                    master_id,
                    revision,
                    g_k_4_r_cn_1,   -- China Expiry Date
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
                    g_k_4_r_9_1_codelist,
                    g_k_4_r_9_2a,            -- Pharm Form term Version Date/Number           HLP-4382: Added missing ICH fields
                    g_k_4_r_9_2b,            -- Pharm Form term Code (EDQM?)                  HLP-4382: Added missing ICH fields
                    g_k_4_r_10_1,            -- Admin Route term Text (to be coded)
                    g_k_4_r_10_1_codelist,   -- Admin Route Halo FK (internal code)
                    g_k_4_r_10_2a,           -- Admin Route Version Date/Number               HLP-4382: Added missing ICH fields
                    g_k_4_r_10_2b,           -- Admin Route term Code (EDQM?)                 HLP-4382: Added missing ICH fields
                    g_k_4_r_11_1,            -- Parent Admin Route term Text (to be coded)
                    g_k_4_r_11_1_codelist,   -- Parent Admin Route Halo FK (internal code)
                    g_k_4_r_11_2a,           -- Parent Admin Route Version Date/Number        HLP-4382: Added missing ICH fields
                    g_k_4_r_11_2b,           -- Parent Admin Route term Code (EDQM?)          HLP-4382: Added missing ICH fields
                    frequency_b_4_k_5_3,
                    expiration_date,
                    g_k_4_r_9_1_local,
                    g_k_4_r_10_1_local,
                    g_k_4_r_7_local,
                    g_k_4_r_8_local,
                    g_k_4_r_11_1_local,
                    daily_dosage,
                    auto_calc_yes_no,
                    last_modified_date
                ) values ( gom_e2br3_g_k_4_r_seq.nextval,
                           case_rec.seq_num,
                           v_fk_drug,                        --PRODUCT_SEQ_NUM,     
                           l_new_master_id,
                           l_revision,
                           case_rec.expiration_date,
                           case_rec.g_k_4_r_1a,
                           case_rec.g_k_4_r_1b,
                           case_rec.g_k_4_r_2,
                           case_rec.g_k_4_r_3,
                           case_rec.g_k_4_r_4,
                           case_rec.g_k_4_r_5,
                           case_rec.g_k_4_r_6a,
                           case_rec.g_k_4_r_6b,
                           case_rec.g_k_4_r_7,
                           case_rec.g_k_4_r_8,
                           nvl(case_rec.g_k_4_r_9_1, l_pharmform_name),      -- Pharm Form term Text (to be coded)
                           l_pharmform,                                      -- Pharm Form Halo FK (internal code)
                           case_rec.g_k_4_r_9_2a,                            -- Pharm Form term Version Date/Number           HLP-4382: Added missing ICH fields
                           nvl(case_rec.g_k_4_r_9_2b, l_pharmform_edqm),     -- Pharm Form term Code (EDQM?)                  HLP-4382: Added missing ICH fields
                           nvl(case_rec.g_k_4_r_10_1, l_adminroute_name),     -- Admin Route term Text (to be coded)
                           l_adminroute,                                     -- Admin Route Halo FK (internal code)
                           case_rec.g_k_4_r_10_2a,                           -- Admin Route Version Date/Number               HLP-4382: Added missing ICH fields
                           nvl(case_rec.g_k_4_r_10_2b, l_adminroute_edqm),   -- Admin Route term Code (EDQM?)                 HLP-4382: Added missing ICH fields
                           case_rec.g_k_4_r_11_1,                            -- Parent Admin Route term Text (to be coded)
                           l_parentadminroute,                               -- Parent Admin Route Halo FK (internal code)
                           case_rec.g_k_4_r_11_2a,                           -- Parent Admin Route Version Date/Number        HLP-4382: Added missing ICH fields
                           case_rec.g_k_4_r_11_2b,                           -- Parent Admin Route term Code (EDQM?)          HLP-4382: Added missing ICH fields
                           case_rec.frequency_b_4_k_5_3,
                           v_expiration_date,
                           case_rec.g_k_4_r_9_1_local,
                           case_rec.g_k_4_r_10_1_local,
                           case_rec.g_k_4_r_7_local,
                           case_rec.g_k_4_r_8_local,
                           case_rec.g_k_4_r_11_1_local,
                           case_rec.daily_dosage,
                           0,--AUTO_CALC_YES_NO
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Dosage Information block - R3 G.k.4.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start PROD_INDICATION_G_K_7_R-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.PROD_INDICATION_G_K_7_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            g_k_2_2 path '$.G_K_2_2',
                            g_k_7_r_1 path '$.G_K_7_R_1',
                            g_k_7_r_2a path '$.G_K_7_R_2A',
                            g_k_7_r_2b path '$.G_K_7_R_2B',  -- NUMBER
                            g_k_7_r_1_local path '$.G_K_7_R_1_LOCAL',
                            g_k_7_r_2b_hlgt_code path '$.G_K_7_R_2B_HLGT_CODE',
                            g_k_7_r_2b_hlt_code path '$.G_K_7_R_2B_HLT_CODE',
                            g_k_7_r_2b_pt_code path '$.G_K_7_R_2B_PT_CODE',
                            g_k_7_r_2b_soc_code path '$.G_K_7_R_2B_SOC_CODE'
                        )
                    )
            ) loop 
            -- Get the Drug FK
            -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
            -- But if more than one Drug, let it crash!
                select
                    min(lk.id)
                into v_fk_drug
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.product_seq_num, lk.seq_num)
                having
                    count(1) = 1;

                insert into gom_e2br3_g_k_7_r (
                    id,
                    seq_num,
                    product_id,
                    master_id,
                    revision,
                    g_k_7_r_1,
                    g_k_7_r_2a,
                    g_k_7_r_2b,
                    g_k_7_r_1_local,
                    g_k_7_r_2b_hlgt_code,
                    g_k_7_r_2b_hlt_code,
                    g_k_7_r_2b_pt_code,
                    g_k_7_r_2b_soc_code,
                    last_modified_date
                ) values ( gom_e2br3_g_k_7_r_seq.nextval,
                           case_rec.seq_num,
                           v_fk_drug,   --PRODUCT_SEQ_NUM,     
                           l_new_master_id,
                           l_revision,
                           case_rec.g_k_7_r_1,
                           case_rec.g_k_7_r_2a,
                           case_rec.g_k_7_r_2b,
                           case_rec.g_k_7_r_1_local,
                           case_rec.g_k_7_r_2b_hlgt_code,
                           case_rec.g_k_7_r_2b_hlt_code,
                           case_rec.g_k_7_r_2b_pt_code,
                           case_rec.g_k_7_r_2b_soc_code,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Drug indication block - R3 G.k.7.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      --------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start CAUSALITY_G_K_9_R-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug  number;
            v_fk_event number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.CAUSALITY_G_K_9_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            event_seq_num path '$.EVENT_SEQ_NUM',
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            g_k_9_i_1 path '$.G_K_9_I_1',
                            g_k_9_i_3_1a path '$.G_K_9_I_3_1A',
                            g_k_9_i_3_1b path '$.G_K_9_I_3_1B',
                            g_k_9_i_3_2a path '$.G_K_9_I_3_2A',
                            g_k_9_i_3_2b path '$.G_K_9_I_3_2B',
                            g_k_9_i_4 path '$.G_K_9_I_4',
                            g_k_9_i_2_r_1 path '$.G_K_9_I_2_R_1',
                            g_k_9_i_2_r_2 path '$.G_K_9_I_2_R_2',
                            g_k_9_i_2_r_3 path '$.G_K_9_I_2_R_3',
                            listedness path '$.LISTEDNESS',
                            rechallenge path '$.RECHALLENGE',
                            dechallenge path '$.DECHALLENGE',
                            aer_rechallenge path '$.AER_RECHALLENGE',
                            aer_dechallenge path '$.AER_DECHALLENGE',
                            g_k_9_i_2_r_2_local path '$.G_K_9_I_2_R_2_LOCAL',
                            dev_event_desc path '$.G_K_9_I_2_R_2_LOCAL',
                            dev_event_desc_local path '$.DEV_EVENT_DESC_LOCAL'
                        )
                    )
            ) loop
                if l_prod_count > 0
                or 1 = 1 then
 
               -- Get the Drug FK
               -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
               -- But if more than one Drug, let it crash!
                    select
                        min(lk.id)
                    into v_fk_drug
                    from
                        gom_e2br3_g_k lk
                    where
                            lk.master_id = l_new_master_id
                        and lk.revision = l_revision
                        and lk.seq_num = nvl(case_rec.product_seq_num, lk.seq_num)
                    having
                        count(1) = 1;
 
               -- Get the Event FK
               -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
               -- But if more than one Drug, let it crash!
                    select
                        min(lk.id)
                    into v_fk_event
                    from
                        gom_e2br3_e lk
                    where
                            lk.master_id = l_new_master_id
                        and lk.revision = l_revision
                        and lk.seq_num = nvl(case_rec.event_seq_num, lk.seq_num)
                    having
                        count(1) = 1;

                    insert into gom_e2br3_g_k_9_i (
                        id,
                        seq_num,      -- DL: Added missing 
                        event_id,     -- DL: FK Parent Reaction 
                        product_id,   -- DL: FK Parent Drug 
                        master_id,
                        revision,
                        g_k_9_i_1,
                        g_k_9_i_3_1a,
                        g_k_9_i_3_1b,
                        g_k_9_i_3_2a,
                        g_k_9_i_3_2b,
                        g_k_9_i_4,
                        g_k_9_i_2_r_1,
                        g_k_9_i_2_r_2,
                        g_k_9_i_2_r_3,
                        g_k_9_i_2_r_listedness,
                        ae_rechallenge,
                        ae_dechallenge,
                        aer_rechallenge,
                        aer_dechallenge,
                        g_k_9_i_2_r_2_local,
                        dev_event_desc,
                        dev_event_desc_local,
                        last_modified_date,
                        auto_calc_yes_no
                    ) values ( gom_e2br3_g_k_9_i_seq.nextval, -- DL: Added missing ID 
                               case_rec.seq_num, 
                  --case_rec.event_seq, 
                               v_fk_event,   --EVENT_SEQ_NUM,   -- DL: Added missing FK Parent Reaction 
                               v_fk_drug,   --PRODUCT_SEQ_NUM,   -- DL: Added missing FK Parent Drug 
                               l_new_master_id,
                               l_revision,
                               case_rec.g_k_9_i_1,
                               case_rec.g_k_9_i_3_1a,
                               case_rec.g_k_9_i_3_1b,
                               case_rec.g_k_9_i_3_2a,
                               case_rec.g_k_9_i_3_2b,
                               case_rec.g_k_9_i_4, 
                  -- HALO supports both binary EU values (1/2) and free-text. For Binary, codes are mapped to the corresponding text values..
                               case k_ema_certification_mode
                                   when 0 then
                                           case length(case_rec.g_k_9_i_2_r_1)
                                               when 1 then
                                                   (
                                                       select
                                                           max(lv_charval2)
                                                       from
                                                           gom_lv
                                                       where
                                                               lv_refid = 523
                                                           and lv_charval3 = to_char(case_rec.g_k_9_i_2_r_1)
                                                   )
                                               else
                                                   case_rec.g_k_9_i_2_r_1
                                           end /* Handle files send with ICH codes */
                                   else
                                       case_rec.g_k_9_i_2_r_1
                               end,
                               case_rec.g_k_9_i_2_r_2,
                               case k_ema_certification_mode
                                   when 0 then
                                           case length(case_rec.g_k_9_i_2_r_3)
                                               when 1 then
                                                   (
                                                       select
                                                           max(lv_charval2)
                                                       from
                                                           gom_lv
                                                       where
                                                               lv_refid = 524
                                                           and lv_charval3 = to_char(case_rec.g_k_9_i_2_r_3)
                                                   )
                                               else
                                                   case_rec.g_k_9_i_2_r_3
                                           end /* Handle files send with ICH codes */
                                   else
                                       case_rec.g_k_9_i_2_r_3
                               end,
                               case_rec.listedness,
                               case_rec.rechallenge,
                               case_rec.dechallenge,
                               case_rec.aer_rechallenge,
                               case_rec.aer_dechallenge,
                               case_rec.g_k_9_i_2_r_2_local,
                               case_rec.dev_event_desc,
                               case_rec.dev_event_desc_local,
                               current_timestamp,
                               0 --AUTO_CALC_YES_NO
                                );

                else
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Skipping import of causality record as parent records are not available - event: '
                                                            || case_rec.event_seq_num
                                                            || ', product: '
                                                            || case_rec.product_seq_num);
                end if;
            end loop;

            begin
                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Updating Chinese causality assessments for ' || l_new_master_id); 
 
            -- Auto-calculate Chinese causality assessments source if not provided
                update gom_e2br3_g_k_9_i g
                set
                    g_k_9_i_2_r_cn_1 = (
                        select
                            case
                                when lv_numval2 = 1 then
                                    1 -- as reported 
                                when lv_numval3 = 1 then
                                    2 -- as determined
                                else
                                    null
                            end
                        from
                            gom_lv
                        where
                                lv_refid = 523
                            and lv_charval2 = g_k_9_i_2_r_1
                    ),
                    last_modified_date = current_timestamp
                where
                        g.master_id = l_new_master_id
                    and g.revision = l_revision
                    and g_k_9_i_2_r_cn_1 is null;
 
            -- Auto-calculate Chinese causality assessments result if not provided
                update gom_e2br3_g_k_9_i g
                set
                    g_k_9_i_2_r_cn_2 = (
                        select
                            max(lv_numval1)
                        from
                            gom_lv
                        where /* max is safe here as there should never be duplicated from-values in the mapping */
                                lv_refid = 804
                            and g_k_9_i_2_r_3 in (
                                select
                                    regexp_substr(lv_charval2, '[^,]+', 1, level)
                                from
                                    dual
                                connect by
                                    regexp_substr(lv_charval2, '[^,]+', 1, level) is not null
                            )
                    ),
                    last_modified_date = current_timestamp
                where
                        g.master_id = l_new_master_id
                    and g.revision = l_revision
                    and g_k_9_i_2_r_cn_2 is null;
 
            -- Auto-calculate Chinese listedness
                update gom_e2br3_g_k_9_i g
                set
                    g_k_9_i_cn_1 = (
                        case
                            when g_k_9_i_2_r_listedness = 2 then
                                1
                            when g_k_9_i_2_r_listedness = 1 then
                                0
                            else
                                null
                        end
                    ),
                    last_modified_date = current_timestamp
                where
                        g.master_id = l_new_master_id
                    and g.revision = l_revision
                    and g_k_9_i_cn_1 is null;

            exception
                when others then
                    errorstring := errorstring
                                   || chr(10)
                                   || ' Import error in China causality block - R3 CN G.k.9.i Chinese fields - unable to auto-calculate the Chinese causality assessments'
                                   ;
                    log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                              'Case ID: '
                              || l_new_master_id
                              || '. '
                              || errorstring
                              || ' Exception: '
                              || sqlerrm
                              || chr(13)
                              || chr(10)
                              || dbms_utility.format_error_backtrace());

            end;

        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Drug-reaction(s) / Event(s) Matrix block - R3 G.k.9.i '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      ------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start INGR_G_K_2_3_R-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.INGR_G_K_2_3_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM', -- DL: Added missing 
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            g_k_2_3_r_1 path '$.G_K_2_3_R_1',
                            g_k_2_3_r_2a path '$.G_K_2_3_R_2A',
                            g_k_2_3_r_2b path '$.G_K_2_3_R_2B',
                            g_k_2_3_r_3a path '$.G_K_2_3_R_3A',
                            g_k_2_3_r_3b path '$.G_K_2_3_R_3B',
                            substance_name_override path '$.SUBSTANCE_NAME_OVERRIDE',
                            subid_target_override path '$.SUBID_TARGET_OVERRIDE',
                            migration_substance_term path '$.MIGRATION_SUBSTANCE_TERM',
                            migration_substance_code path '$.MIGRATION_SUBSTANCE_CODE',
                            migration_substance_type path '$.MIGRATION_SUBSTANCE_TYPE',
                            whodrug_id path '$.WHODRUG_ID',
                            g_k_2_3_r_1_local path '$.INCIDENT_DRUG_SUBSTANCE_NAME_LOCAL'
                        )
                    )
            ) loop 
         -- Get the Drug FK
         -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
         -- But if more than one Drug, let it crash!
                select
                    min(lk.id)
                into v_fk_drug
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.product_seq_num, lk.seq_num)
                having
                    count(1) = 1;

                insert into gom_e2br3_g_k_2_3_r (
                    id,
                    seq_num,
                    product_id,   -- DL: This means parent Drug                                              
                    master_id,
                    revision,
                    g_k_2_3_r_1,
                    g_k_2_3_r_2a,
                    g_k_2_3_r_2b,
                    g_k_2_3_r_3a,
                    g_k_2_3_r_3b,
                    substance_name_override,
                    subid_target_override,
                    migration_substance_term,
                    migration_substance_code,
                    migration_substance_type,
                    whodrug_id,
                    g_k_2_3_r_1_local,
                    last_modified_date
                ) values ( gom_e2br3_g_k_2_3_r_seq.nextval, -- DL: Added missing ID 
                           case_rec.seq_num, -- DL: TODO  Needs Substance reference! 
                           v_fk_drug,   --PRODUCT_ID,   -- DL: Added missing, This means parent Drug     
                           l_new_master_id,
                           l_revision,
                           case_rec.g_k_2_3_r_1,
                           case_rec.g_k_2_3_r_2a,
                           case_rec.g_k_2_3_r_2b,
                           case_rec.g_k_2_3_r_3a,
                           case_rec.g_k_2_3_r_3b,
                           case_rec.substance_name_override,
                           case_rec.subid_target_override,
                           case_rec.migration_substance_term,
                           case_rec.migration_substance_code,
                           case_rec.migration_substance_type,
                           case_rec.whodrug_id,
                           case_rec.g_k_2_3_r_1_local,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Substance block - R3 G.k.2.3.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start ADD_INFO_DRUG_G_K_10_R-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.ADD_INFO_DRUG_G_K_10_R[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            g_k_10_r path '$.G_K_10_R'
                        )
                    )
            ) loop
            -- Get the Drug FK
            -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
            -- But if more than one Drug, let it crash!
                select
                    min(lk.id)
                into v_fk_drug
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.product_seq_num, lk.seq_num)
                having
                    count(1) = 1;

                insert into gom_e2br3_g_k_10_r (
                    id,
                    seq_num,
                    product_id,
                    master_id,
                    revision,
                    g_k_10_r,
                    last_modified_date
                ) values ( gom_e2br3_g_k_10_r_seq.nextval,
                           case_rec.seq_num,
                           v_fk_drug,   --PRODUCT_SEQ_NUM,     
                           l_new_master_id,
                           l_revision,
                           case_rec.g_k_10_r,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Additional Information on Drug block - R3 G.k.10.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
      
    ------------------------------------------------------------------------------------- 

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start G_K_DEVICE-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_drug   number;
            v_fk_device number;
            v_mfr_inv   number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.DEVICE_G_K[*]'
                        columns (
                            seq_num1 for ordinality,
                            product_local_code path '$.PRODUCT_SEQ_NUM',
                            br_explant_surgeon path '$.BR_EXPLANT_SURGEON',
                            br_implant_surgeon path '$.BR_IMPLANT_SURGEON',
                            catalog_ref_num path '$.CATALOG_REF_NUM',
                            catalog_ref_num_override path '$.CATALOG_REF_NUM_OVERRIDE',
                            ce_mark path '$.CE_MARK',
                            certifying_auth path '$.CERTIFYING_AUTH',
                            certifying_auth_num path '$.CERTIFYING_AUTH_NUM',
                            covid_related_flag path '$.COVID_RELATED_FLAG',
                            defective_qty path '$.DEFECTIVE_QTY',
                            dev_accessories path '$.DEV_ACCESSORIES',
                            dev_age path '$.DEV_AGE',
                            dev_age_unit path '$.DEV_AGE_UNIT',
                            dev_associated path '$.DEV_ASSOCIATED',
                            dev_avail_for_eval path '$.DEV_AVAIL_FOR_EVAL',
                            dev_class path '$.DEV_CLASS',
                            dev_class_ivdd path '$.DEV_CLASS_IVDD',
                            dev_class_ivdr path '$.DEV_CLASS_IVDR',
                            dev_class_ivdr_id path '$.DEV_CLASS_IVDR_ID',
                            dev_class_mdd path '$.DEV_CLASS_MDD',
                            dev_class_mdr path '$.DEV_CLASS_MDR',
                            dev_class_mdr_id path '$.DEV_CLASS_MDR_ID',
                            dev_component_name path '$.DEV_COMPONENT_NAME',
                            dev_description path '$.DEV_DESCRIPTION',
                            dev_description_override path '$.DEV_DESCRIPTION_OVERRIDE',
                            dev_expiry_date path '$.DEV_EXPIRY_DATE',
                            dev_firmware_ver path '$.DEV_FIRMWARE_VER',
                            dev_implant_reason path '$.DEV_IMPLANT_REASON',
                            dev_market_date_month path '$.DEV_MARKET_DATE_MONTH',
                            dev_market_date_type path '$.DEV_MARKET_DATE_TYPE',
                            dev_market_date_year path '$.DEV_MARKET_DATE_YEAR',
                            dev_mfr_date path '$.DEV_MFR_DATE',
                            dev_mfr_date_local path '$.DEV_MFR_DATE_LOCAL',
                            dev_returned_to_mfr path '$.DEV_RETURNED_TO_MFR',
                            dev_serv_by3_party path '$.DEV_SERV_BY3_PARTY',
                            dev_software_ver path '$.DEV_SOFTWARE_VER',
                            dev_software_ver_local path '$.DEV_SOFTWARE_VER_LOCAL',
                            dev_type path '$.DEV_TYPE',
                            device_last_maintained_date path '$.DEVICE_LAST_MAINTAINED_DATE',
                            devid_target_override path '$.DEVID_TARGET_OVERRIDE',
                            explant_facility_name path '$.EXPLANT_FACILITY_NAME',
                            explant_indication path '$.EXPLANT_INDICATION',
                            explanted_date_from path '$.EXPLANTED_DATE_FROM',
                            explanted_date_to path '$.EXPLANTED_DATE_TO',
                            implant_duration_days path '$.IMPLANT_DURATION_DAYS',
                            implant_duration_months path '$.IMPLANT_DURATION_MONTHS',
                            implant_duration_years path '$.IMPLANT_DURATION_YEARS',
                            implant_facility_name path '$.IMPLANT_FACILITY_NAME',
                            implant_filler path '$.IMPLANT_FILLER',
                            implant_leftright path '$.IMPLANT_LEFTRIGHT',
                            implant_profile path '$.IMPLANT_PROFILE',
                            implant_volume path '$.IMPLANT_VOLUME',
                            implanted_date_from path '$.IMPLANTED_DATE_FROM',
                            implanted_date_to path '$.IMPLANTED_DATE_TO',
                            ivd_device_desc path '$.IVD_DEVICE_DESC',
                            lot_batch_num path '$.LOT_BATCH_NUM',
                            lot_batch_num_local path '$.LOT_BATCH_NUM_LOCAL',
                            model_num path '$.MODEL_NUM',
                            model_num_override path '$.MODEL_NUM_OVERRIDE',
                            muscle_placement path '$.MUSCLE_PLACEMENT',
                            nomenclature_code path '$.NOMENCLATURE_CODE',
                            nomenclature_code_text path '$.NOMENCLATURE_CODE_TEXT',
                            nomenclature_system path '$.NOMENCLATURE_SYSTEM',
                            nomenclature_system_other path '$.NOMENCLATURE_SYSTEM_OTHER',
                            num_of_devices_involved path '$.NUM_OF_DEVICES_INVOLVED',
                            product_name_override path '$.PRODUCT_NAME_OVERRIDE',
                            map_reported_device_id path '$.MAP_REPORTED_DEVICE_ID',
                            serial_num path '$.SERIAL_NUM',
                            trademark_name path '$.TRADEMARK_NAME',
                            trademark_name_override path '$.TRADEMARK_NAME_OVERRIDE',
                            udi_di path '$.UDI_DI',
                            udi_di_basic path '$.UDI_DI_BASIC',
                            udi_di_basic_local path '$.UDI_DI_BASIC_LOCAL',
                            udi_di_unit_use path '$.UDI_DI_UNIT_USE',
                            udi_override path '$.UDI_OVERRIDE',
                            udi_pi path '$.UDI_PI',
                            dev_current_dev_loc path '$.DEV_CURRENT_DEV_LOC',
                            dev_current_dev_loc_local path '$.DEV_CURRENT_DEV_LOC_LOCAL',
                            dev_current_dev_loc_other path '$.DEV_CURRENT_DEV_LOC_OTHER',
                            dev_current_dev_loc_other_local path '$.DEV_CURRENT_DEV_LOC_OTHER_LOCAL',
                            dev_operator_at_event path '$.DEV_OPERATOR_AT_EVENT',
                            dev_operator_at_event_local path '$.DEV_OPERATOR_AT_EVENT_LOCAL',
                            dev_operator_at_event_other path '$.DEV_OPERATOR_AT_EVENT_OTHER',
                            dev_operator_at_event_other_local path '$.DEV_OPERATOR_AT_EVENT_OTHER_LOCAL',
                            dev_patient_remedial_action path '$.DEV_PATIENT_REMEDIAL_ACTION',
                            dev_usage path '$.DEV_USAGE',
                            dev_usage_local path '$.DEV_USAGE_LOCAL',
                            dev_usage_other path '$.DEV_USAGE_OTHER',
                            dev_usage_other_local path '$.DEV_USAGE_OTHER_LOCAL',
                            product_name path '$.PRODUCT_NAME',
                            fda_exemption_num path '$.FDA_EXEMPTION_NUM',
                            incision_site path '$.INCISION_SITE',
                            medical_device_info path '$.MEDICAL_DEVICE_INFO',
                            remedial_action_flag path '$.REMEDIAL_ACTION_FLAG',
                            remedial_action_initiated_id path '$.REMEDIAL_ACTION_INITIATED_ID',
                            remedial_action_initiated_other path '$.REMEDIAL_ACTION_INITIATED_OTHER',
                            report_type_medwatch path '$.REPORT_TYPE_MEDWATCH',
                            nomenclature_ct path '$.NOMENCLATURE_CT',
                            dev_imdrf_code_missing path '$.DEV_IMDRF_CODE_MISSING',
                            dev_remedial_action_hcf path '$.DEV_REMEDIAL_ACTION_HCF',
                            fda_g_k_10_1 path '$.FDA_G_K_10_1',
                            fda_g_k_12_r_1 path '$.FDA_G_K_12_R_1',
                            fda_g_k_12_r_2_r format json path '$.FDA_G_K_12_R_2_R',
                            fda_g_k_12_r_11_r format json path '$.FDA_G_K_12_R_11_R'
                        )
                    )
            ) loop 
            -- Get the Drug FK
            -- If case_rec.PRODUCT_SEQ_NUM is not provided, then assume the 1 Drug
            -- But if more than one Drug, let it crash!
                select
                    min(lk.id)
                into v_fk_drug
                from
                    gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.product_local_code, lk.seq_num)
                having
                    count(1) = 1;

                begin
                    l_lcrd := length(case_rec.device_last_maintained_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_dev_last_maintain_date := to_date ( case_rec.device_last_maintained_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_dev_last_maintain_date := to_date ( case_rec.device_last_maintained_date, 'YYYYMMDD' );
                        else
                            case_rec.device_last_maintained_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.device_last_maintained_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.device_last_maintained_date;

                        case_rec.device_last_maintained_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_expiry_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_dev_expiry_date := to_date ( case_rec.dev_expiry_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_dev_expiry_date := to_date ( case_rec.dev_expiry_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_expiry_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.dev_expiry_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_expiry_date;

                        case_rec.dev_expiry_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_mfr_date);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_dev_mfr_date := to_date ( case_rec.dev_mfr_date, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_dev_mfr_date := to_date ( case_rec.dev_mfr_date, 'YYYYMMDD' );
                        else
                            case_rec.dev_mfr_date := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.dev_mfr_date;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_mfr_date;

                        case_rec.dev_mfr_date := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_mfr_date_local);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_dev_mfr_date_local := to_date ( case_rec.dev_mfr_date_local, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_dev_mfr_date_local := to_date ( case_rec.dev_mfr_date_local, 'YYYYMMDD' );
                        else
                            case_rec.dev_mfr_date_local := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.dev_mfr_date_local;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_mfr_date_local;

                        case_rec.dev_mfr_date_local := null;
                end;

                begin
                    l_lcrd := length(case_rec.dev_returned_to_mfr);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_dev_return_to_mfr := to_date ( case_rec.dev_returned_to_mfr, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_dev_return_to_mfr := to_date ( case_rec.dev_returned_to_mfr, 'YYYYMMDD' );
                        else
                            case_rec.dev_returned_to_mfr := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.dev_returned_to_mfr;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.dev_returned_to_mfr;

                        case_rec.dev_returned_to_mfr := null;
                end;

                begin
                    l_lcrd := length(case_rec.explanted_date_from);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_explanted_date_from := to_date ( case_rec.explanted_date_from, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_explanted_date_from := to_date ( case_rec.explanted_date_from, 'YYYYMMDD' );
                        else
                            case_rec.explanted_date_from := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.explanted_date_from;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.explanted_date_from;

                        case_rec.explanted_date_from := null;
                end;

                begin
                    l_lcrd := length(case_rec.explanted_date_to);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_explanted_date_to := to_date ( case_rec.explanted_date_to, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_explanted_date_to := to_date ( case_rec.explanted_date_to, 'YYYYMMDD' );
                        else
                            case_rec.explanted_date_to := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.explanted_date_to;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.explanted_date_to;

                        case_rec.explanted_date_to := null;
                end;

                begin
                    l_lcrd := length(case_rec.implanted_date_from);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_implanted_date_from := to_date ( case_rec.implanted_date_from, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_implanted_date_from := to_date ( case_rec.implanted_date_from, 'YYYYMMDD' );
                        else
                            case_rec.implanted_date_from := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.implanted_date_from;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.implanted_date_from;

                        case_rec.implanted_date_from := null;
                end;

                begin
                    l_lcrd := length(case_rec.implanted_date_to);
                    if ( l_lcrd > 0 ) then
                        if ( l_lcrd = 14 ) then
                            l_implanted_date_to := to_date ( case_rec.implanted_date_to, 'YYYYMMDDHH24MISS' );
                        elsif ( l_lcrd = 8 ) then
                            l_implanted_date_to := to_date ( case_rec.implanted_date_to, 'YYYYMMDD' );
                        else
                            case_rec.implanted_date_to := null;
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                           || case_rec.implanted_date_to;

                        end if;

                    end if;

                exception
                    when value_error then
                        errorstring := errorstring
                                       || chr(10)
                                       || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                       || case_rec.implanted_date_to;

                        case_rec.implanted_date_to := null;
                end;

                v_fk_device := seq_gom_e2br3_g_k_device_pk.nextval;
                insert into gom_e2br3_g_k_device (
                    gom_e2br3_g_k_device_id,
                    master_id,
                    revision,
                    br_explant_surgeon,
                    br_implant_surgeon,
                    catalog_ref_num,
                    catalog_ref_num_override,
                    ce_mark,
                    certifying_auth,
                    certifying_auth_num,
                    covid_related_flag,
                    created_date,
                    defective_qty,
                    dev_accessories,
                    dev_age,
                    dev_age_unit,
                    dev_associated,
                    dev_avail_for_eval,
                    dev_class,
                    dev_class_ivdd,
                    dev_class_ivdr,
                    dev_class_ivdr_id,
                    dev_class_mdd,
                    dev_class_mdr,
                    dev_class_mdr_id,
                    dev_component_name,
                    dev_description,
                    dev_description_override,
                    dev_expiry_date,
                    dev_firmware_ver,
                    dev_implant_reason,
                    gom_e2br3_g_k_id,
                    dev_market_date_month,
                    dev_market_date_type,
                    dev_market_date_year,
                    dev_mfr_date,
                    dev_mfr_date_local,
                    dev_returned_to_mfr,
                    dev_serv_by3_party,
                    dev_software_ver,
                    dev_software_ver_local,
                    dev_type,
                    device_last_maintained_date,
                    devid_target_override,
                    explant_facility_name,
                    explant_indication,
                    explanted_date_from,
                    explanted_date_to,
                    implant_duration_days,
                    implant_duration_months,
                    implant_duration_years,
                    implant_facility_name,
                    implant_filler,
                    implant_leftright,
                    implant_profile,
                    implant_volume,
                    implanted_date_from,
                    implanted_date_to,
                    ivd_device_desc,
                    lot_batch_num,
                    lot_batch_num_local,
                    model_num,
                    model_num_override,
                    muscle_placement,
                    nomenclature_code,
                    nomenclature_code_text,
                    nomenclature_system,
                    nomenclature_system_other,
                    num_of_devices_involved,
                    product_name_override,
                    map_reported_device_id,
                    serial_num,
                    trademark_name,
                    trademark_name_override,
                    udi_di,
                    udi_di_basic,
                    udi_di_basic_local,
                    udi_di_unit_use,
                    udi_override,
                    udi_pi,
                    dev_current_dev_loc,
                    dev_current_dev_loc_local,
                    dev_current_dev_loc_other,
                    dev_current_dev_loc_other_local,
                    dev_operator_at_event,
                    dev_operator_at_event_local,
                    dev_operator_at_event_other,
                    dev_operator_at_event_other_local,
                    dev_patient_remedial_action,
                    dev_usage,
                    dev_usage_local,
                    dev_usage_other,
                    dev_usage_other_local,
                    product_name,
                    fda_exemption_num,
                    incision_site,
                    medical_device_info,
                    remedial_action_flag,
                    remedial_action_initiated_id,
                    remedial_action_initiated_other,
                    report_type_medwatch,
                    nomenclature_ct,
                    seq_num,
                    last_modified_date,
                    dev_imdrf_code_missing,
                    dev_remedial_action_hcf,
                    fda_g_k_10_1,
                    fda_g_k_12_r_1,
                    fda_g_k_12_r_2_r,
                    fda_g_k_12_r_11_r
                ) values ( v_fk_device,
                           l_new_master_id,
                           l_revision,
                           case_rec.br_explant_surgeon,
                           case_rec.br_implant_surgeon,
                           case_rec.catalog_ref_num,
                           case_rec.catalog_ref_num_override,
                           case_rec.ce_mark,
                           case_rec.certifying_auth,
                           case_rec.certifying_auth_num,
                           case_rec.covid_related_flag,
                           current_timestamp,
                           case_rec.defective_qty,
                           case_rec.dev_accessories,
                           case_rec.dev_age,
                           case_rec.dev_age_unit,
                           case_rec.dev_associated,
                           case_rec.dev_avail_for_eval,
                           case_rec.dev_class,
                           case_rec.dev_class_ivdd,
                           case_rec.dev_class_ivdr,
                           case_rec.dev_class_ivdr_id,
                           case_rec.dev_class_mdd,
                           case_rec.dev_class_mdr,
                           case_rec.dev_class_mdr_id,
                           case_rec.dev_component_name,
                           case_rec.dev_description,
                           case_rec.dev_description_override,
                           l_dev_expiry_date,
                           case_rec.dev_firmware_ver,
                           case_rec.dev_implant_reason,
                           v_fk_drug,
                           case_rec.dev_market_date_month,
                           case_rec.dev_market_date_type,
                           case_rec.dev_market_date_year,
                           l_dev_mfr_date,
                           l_dev_mfr_date_local,
                           l_dev_return_to_mfr,
                           case_rec.dev_serv_by3_party,
                           case_rec.dev_software_ver,
                           case_rec.dev_software_ver_local,
                           case_rec.dev_type,
                           l_dev_last_maintain_date,
                           case_rec.devid_target_override,
                           case_rec.explant_facility_name,
                           case_rec.explant_indication,
                           l_explanted_date_from,
                           l_explanted_date_to,
                           case_rec.implant_duration_days,
                           case_rec.implant_duration_months,
                           case_rec.implant_duration_years,
                           case_rec.implant_facility_name,
                           case_rec.implant_filler,
                           case_rec.implant_leftright,
                           case_rec.implant_profile,
                           case_rec.implant_volume,
                           l_implanted_date_from,
                           l_implanted_date_to,
                           case_rec.ivd_device_desc,
                           case_rec.lot_batch_num,
                           case_rec.lot_batch_num_local,
                           case_rec.model_num,
                           case_rec.model_num_override,
                           case_rec.muscle_placement,
                           case_rec.nomenclature_code,
                           case_rec.nomenclature_code_text,
                           case_rec.nomenclature_system,
                           case_rec.nomenclature_system_other,
                           case_rec.num_of_devices_involved,
                           case_rec.product_name_override,
                           case_rec.map_reported_device_id,
                           case_rec.serial_num,
                           case_rec.trademark_name,
                           case_rec.trademark_name_override,
                           case_rec.udi_di,
                           case_rec.udi_di_basic,
                           case_rec.udi_di_basic_local,
                           case_rec.udi_di_unit_use,
                           case_rec.udi_override,
                           case_rec.udi_pi,
                           case_rec.dev_current_dev_loc,
                           case_rec.dev_current_dev_loc_local,
                           case_rec.dev_current_dev_loc_other,
                           case_rec.dev_current_dev_loc_other_local,
                           case_rec.dev_operator_at_event,
                           case_rec.dev_operator_at_event_local,
                           case_rec.dev_operator_at_event_other,
                           case_rec.dev_operator_at_event_other_local,
                           case_rec.dev_patient_remedial_action,
                           case_rec.dev_usage,
                           case_rec.dev_usage_local,
                           case_rec.dev_usage_other,
                           case_rec.dev_usage_other_local,
                           case_rec.product_name,
                           case_rec.fda_exemption_num,
                           case_rec.incision_site,
                           case_rec.medical_device_info,
                           case_rec.remedial_action_flag,
                           case_rec.remedial_action_initiated_id,
                           case_rec.remedial_action_initiated_other,
                           case_rec.report_type_medwatch,
                           case_rec.nomenclature_ct,
                           (
                               select
                                   nvl(
                                       max(seq_num),
                                       0
                                   ) + 1
                               from
                                   gom_e2br3_g_k_device
                               where
                                       master_id = l_new_master_id
                                   and revision = l_revision
                           ),
                           current_timestamp,
                           case_rec.dev_imdrf_code_missing,
                           case_rec.dev_remedial_action_hcf,
                           case_rec.fda_g_k_10_1,
                           case_rec.fda_g_k_12_r_1,
                           trim(replace(
                               rtrim(
                                   ltrim(case_rec.fda_g_k_12_r_2_r, '["'),
                                   '"]'
                               ),
                               '","',
                               ':'
                           )),
                           trim(replace(
                               rtrim(
                                   ltrim(case_rec.fda_g_k_12_r_11_r, '["'),
                                   '"]'
                               ),
                               '","',
                               ':'
                           )) );

                update gom_e2br3_g_k
                set
                    product_type = 3
                where
                        master_id = l_new_master_id
                    and revision = l_revision
                    and id = v_fk_drug;

                for dev_country_rec in (
                    select
                        *
                    from
                            json_table ( l_json_text, '$.DEVICE_G_K[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    nested path '$.DEVICE_COUNTRY[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            country_value path '$.COUNTRY_VALUE',
                                            country_region_type_id path '$.COUNTRY_REGION_TYPE_ID'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = case_rec.seq_num1
                ) loop
                    log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start dev_country block import. Case ID: '
                                                            || l_new_master_id
                                                            || dev_country_rec.country_value
                                                            || dev_country_rec.country_region_type_id);

                    insert into gom_dev_distrib_country (
                        gom_dev_distrib_country_id,
                        gom_e2br3_g_k_device_id,
                        country_value,
                        country_region_type_id,
                        created_date,
                        last_modified_date
                    ) values ( seq_gom_dev_distrib_country_pk.nextval,
                               v_fk_device,
                               dev_country_rec.country_value,
                               dev_country_rec.country_region_type_id,
                               current_timestamp,
                               current_timestamp );

                    for dev_nb_rec in (
                        select
                            *
                        from
                                json_table ( l_json_text, '$.DEVICE_G_K[*]'
                                    columns (
                                        seq_num1 for ordinality,
                                        nested path '$.DEV_NB[*]'
                                            columns (
                                                seq_num3 for ordinality,
                                                dev_nb_type_id path '$.DEV_NB_TYPE_ID',
                                                nb_num_value path '$.NB_NUM_VALUE'
                                            )
                                    )
                                )
                            i
                        where
                            i.seq_num1 = case_rec.seq_num1
                    ) loop
                        begin
                            log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start GOM_DEV_NB_NUM block import complete. Case ID: '
                                                                    || l_new_master_id
                                                                    || ' '
                                                                    || v_fk_device
                                                                    || ' '
                                                                    || dev_nb_rec.dev_nb_type_id
                                                                    || ' '
                                                                    || dev_nb_rec.nb_num_value);
--                        
                            if dev_nb_rec.dev_nb_type_id is not null then
                                insert into gom_dev_nb_num (
                                    gom_dev_nb_num_id,
                                    gom_e2br3_g_k_device_id,
                                    dev_nb_type_id,
                                    nb_num_value,
                                    last_modified_date,
                                    created_date
                                ) values ( seq_gom_dev_nb_num_pk.nextval,
                                           v_fk_device,
                                           dev_nb_rec.dev_nb_type_id,
                                           dev_nb_rec.nb_num_value,
                                           current_timestamp,
                                           current_timestamp );

                            end if;

                        exception
                            when others then
                                errorstring := errorstring
                                               || chr(10)
                                               || ' Import error in DEVICE GOM_DEV_NB_NUM indication block - R3 GOM_DEV_NB_NUM '
                                               || substr(sqlerrm, 1, 4000);

                                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                          'Case ID: '
                                          || l_new_master_id
                                          || '. '
                                          || errorstring
                                          || ' Exception: '
                                          || sqlerrm
                                          || chr(13)
                                          || chr(10)
                                          || dbms_utility.format_error_backtrace());

                        end;
--                

                        for mfr_rec in (
                            select
                                *
                            from
                                    json_table ( l_json_text, '$.DEVICE_G_K[*]'
                                        columns (
                                            seq_num1 for ordinality,
                                            nested path '$.DEV_MFR_INV[*]'
                                                columns (
                                                    seq_num4 for ordinality,
                                                    corrective_action path '$.CORRECTIVE_ACTION',
                                                    corrective_action_narrative path '$.CORRECTIVE_ACTION_NARRATIVE',
                                                    corrective_action_schedule_narrative path '$.CORRECTIVE_ACTION_SCHEDULE_NARRATIVE'
                                                    ,
                                                    created_date path '$.CREATED_DATE',
                                                    dev_eval_by_mfr path '$.DEV_EVAL_BY_MFR',
                                                    final_comments_narrative path '$.FINAL_COMMENTS_NARRATIVE',
                                                    further_investigation_narrative path '$.FURTHER_INVESTIGATION_NARRATIVE',
                                                    imdrf_missing_code_cause_inv_narrative path '$.IMDRF_MISSING_CODE_CAUSE_INV_NARRATIVE'
                                                    ,
                                                    imdrf_missing_comp_codes_narrative path '$.IMDRF_MISSING_COMP_CODES_NARRATIVE',
                                                    initial_correc_action_narrative path '$.INITIAL_CORREC_ACTION_NARRATIVE',
                                                    internal_outcome path '$.INTERNAL_OUTCOME',
                                                    internal_outcome_notes path '$.INTERNAL_OUTCOME_NOTES',
                                                    intervention_required_flag path '$.INTERVENTION_REQUIRED_FLAG',
                                                    investigation_completed_flag path '$.INVESTIGATION_COMPLETED_FLAG',
                                                    other_reason_non_eval path '$.OTHER_REASON_NON_EVAL',
                                                    prelim_analysis path '$.PRELIM_ANALYSIS',
                                                    proc_causality_company path '$.PROC_CAUSALITY_COMPANY',
                                                    proc_causality_reported path '$.PROC_CAUSALITY_REPORTED',
                                                    ptc_flag path '$.PTC_FLAG',
                                                    ptc_id_device path '$.PTC_ID_DEVICE',
                                                    rationale_no_review path '$.RATIONALE_NO_REVIEW',
                                                    reason_non_eval path '$.REASON_NON_EVAL',
                                                    reportable_malfunction_flag path '$.REPORTABLE_MALFUNCTION_FLAG',
                                                    risk_adequate_flag path '$.RISK_ADEQUATE_FLAG',
                                                    risk_results path '$.RISK_RESULTS',
                                                    risk_reviewed_flag path '$.RISK_REVIEWED_FLAG',
                                                    root_cause_confirmed path '$.ROOT_CAUSE_CONFIRMED',
                                                    root_causes path '$.ROOT_CAUSES',
                                                    why_not_reportable path '$.WHY_NOT_REPORTABLE'
                                                )
                                        )
                                    )
                                k
                            where
                                k.seq_num1 = case_rec.seq_num1
                        ) loop
                            begin
                                v_mfr_inv := seq_gom_dev_mfr_inv_pk.nextval;
                                insert into gom_dev_mfr_inv (
                                    gom_dev_mfr_inv_id,
                                    master_id,
                                    revision,
                                    gom_e2br3_g_k_device_id,
                                    created_date,
                                    last_modified_date,
                                    corrective_action,
                                    corrective_action_narrative,
                                    corrective_action_schedule_narrative,
                                    dev_eval_by_mfr,
                                    final_comments_narrative,
                                    further_investigation_narrative,
                                    imdrf_missing_code_cause_inv_narrative,
                                    imdrf_missing_comp_codes_narrative,
                                    initial_correc_action_narrative,
                                    internal_outcome,
                                    internal_outcome_notes,
                                    intervention_required_flag,
                                    investigation_completed_flag,
                                    other_reason_non_eval,
                                    prelim_analysis,
                                    proc_causality_company,
                                    proc_causality_reported,
                                    ptc_flag,
                                    ptc_id_device,
                                    rationale_no_review,
                                    reason_non_eval,
                                    reportable_malfunction_flag,
                                    risk_adequate_flag,
                                    risk_results,
                                    risk_reviewed_flag,
                                    root_cause_confirmed,
                                    root_causes,
                                    why_not_reportable,
                                    seq_num
                                ) values ( v_mfr_inv,
                                           l_new_master_id,
                                           l_revision,
                                           v_fk_device,
                                           current_timestamp,
                                           current_timestamp,
                                           mfr_rec.corrective_action,
                                           mfr_rec.corrective_action_narrative,
                                           mfr_rec.corrective_action_schedule_narrative,
                                           mfr_rec.dev_eval_by_mfr,
                                           mfr_rec.final_comments_narrative,
                                           mfr_rec.further_investigation_narrative,
                                           mfr_rec.imdrf_missing_code_cause_inv_narrative,
                                           mfr_rec.imdrf_missing_comp_codes_narrative,
                                           mfr_rec.initial_correc_action_narrative,
                                           mfr_rec.internal_outcome,
                                           mfr_rec.internal_outcome_notes,
                                           mfr_rec.intervention_required_flag,
                                           mfr_rec.investigation_completed_flag,
                                           mfr_rec.other_reason_non_eval,
                                           mfr_rec.prelim_analysis,
                                           mfr_rec.proc_causality_company,
                                           mfr_rec.proc_causality_reported,
                                           mfr_rec.ptc_flag,
                                           mfr_rec.ptc_id_device,
                                           mfr_rec.rationale_no_review,
                                           mfr_rec.reason_non_eval,
                                           mfr_rec.reportable_malfunction_flag,
                                           mfr_rec.risk_adequate_flag,
                                           mfr_rec.risk_results,
                                           mfr_rec.risk_reviewed_flag,
                                           mfr_rec.root_cause_confirmed,
                                           mfr_rec.root_causes,
                                           mfr_rec.why_not_reportable,
                                           (
                                               select
                                                   nvl(
                                                       max(seq_num),
                                                       0
                                                   ) + 1
                                               from
                                                   gom_dev_mfr_inv
                                               where
                                                       master_id = l_new_master_id
                                                   and revision = l_revision
                                           ) );

                            exception
                                when others then
                                    errorstring := errorstring
                                                   || chr(10)
                                                   || ' Import error in GOM_DEV_MFR_INV indication block - R3 GOM_DEV_MFR_INV '
                                                   || substr(sqlerrm, 1, 4000);

                                    log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                              'Case ID: '
                                              || l_new_master_id
                                              || '. '
                                              || errorstring
                                              || ' Exception: '
                                              || sqlerrm
                                              || chr(13)
                                              || chr(10)
                                              || dbms_utility.format_error_backtrace());

                            end;

                            for mfr_code_rec in (
                                select
                                    *
                                from
                                        json_table ( l_json_text, '$.DEVICE_G_K[*].DEV_MFR_INV[*]'
                                            columns (
                                                seq_num4 for ordinality,
                                                nested path '$.DEVICE_MFR_CODE[*]'
                                                    columns (
                                                        seq_num5 for ordinality,
                                                        code_choice_type_id path '$.CODE_CHOICE_TYPE_ID',
                                                        code_choice_value path '$.CODE_CHOICE_VALUE',
                                                        seq_significance path '$.SEQ_SIGNIFICANCE'
                                                    )
                                            )
                                        )
                                    m
                                where
                                    m.seq_num4 = case_rec.seq_num1
                            ) loop
                                log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start DEVICE_MFR_CODE block import complete. Case ID: '
                                                                        || l_new_master_id
                                                                        || ' '
                                                                        || mfr_code_rec.code_choice_type_id
                                                                        || ' '
                                                                        || mfr_code_rec.code_choice_value
                                                                        || ' '
                                                                        || mfr_code_rec.seq_significance);

                                begin
                                    insert into gom_dev_mfr_inv_code_choice (
                                        gom_dev_mfr_inv_code_choice_id,
                                        gom_dev_mfr_inv_id,
                                        seq_significance,
                                        code_choice_value,
                                        code_choice_type_id,
                                        last_modified_date
                                    ) values ( seq_gom_dev_mfr_inv_code_choice_pk.nextval,
                                               v_mfr_inv,
                                               mfr_code_rec.seq_significance,
                                               mfr_code_rec.code_choice_value,
                                               mfr_code_rec.code_choice_type_id,
                                               current_timestamp );

                                exception
                                    when others then
                                        errorstring := errorstring
                                                       || chr(10)
                                                       || ' Import error in  DEVICE_MFR_CODE indication block - R3 G_K_DEVICE '
                                                       || substr(sqlerrm, 1, 1000);

                                        log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                                                  'Case ID: '
                                                  || l_new_master_id
                                                  || '. '
                                                  || errorstring
                                                  || ' Exception: '
                                                  || sqlerrm
                                                  || chr(13)
                                                  || chr(10)
                                                  || dbms_utility.format_error_backtrace());

                                end;

                            end loop;

                        end loop;

                    end loop;

                end loop;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in DEVICE G_K indication block - R3 G_K_DEVICE '
                               || substr(sqlerrm, 1, 4000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      
    --------------------------------------------------------------------------------------------------------------------------------------------------------------------------

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start DEV_SIMILAR_INC block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_similar_incident number;
            v_fk_event            number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.DEV_SIMILAR_INC[*]'
                        columns (
                            seq_num1 for ordinality,
                            event_seq_num path '$.EVENT_SEQ_NUM',
                            how_were_determined path '$.HOW_WERE_DETERMINED',
                            imdrf_codes_annex_a_flag path '$.IMDRF_CODES_ANNEX_A_FLAG',
                            imdrf_codes_annex_c_flag path '$.IMDRF_CODES_ANNEX_C_FLAG',
                            md_codes_choice1_code path '$.MD_CODES_CHOICE1_CODE',
                            md_codes_choice1_term path '$.MD_CODES_CHOICE1_TERM',
                            number_based_on path '$.NUMBER_BASED_ON',
                            number_based_on_other_narrative path '$.NUMBER_BASED_ON_OTHER_NARRATIVE',
                            other_in_house_codes path '$.OTHER_IN_HOUSE_CODES',
                            other_in_house_codes_text path '$.OTHER_IN_HOUSE_CODES_TEXT',
                            other_repg_codes_flag path '$.OTHER_REPG_CODES_FLAG',
                            other_repg_codes_text path '$.OTHER_REPG_CODES_TEXT',
                            root_cause_codes_choice1_code path '$.ROOT_CAUSE_CODES_CHOICE1_CODE',
                            root_cause_codes_choice1_term path '$.ROOT_CAUSE_CODES_CHOICE1_TERM',
                            similar_variant path '$.SIMILAR_VARIANT',
                            similar_variant_details path '$.SIMILAR_VARIANT_DETAILS'
                        )
                    )
            ) loop
                select
                    min(lk.id)
                into v_fk_event
                from
                    gom_e2br3_e lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = nvl(case_rec.event_seq_num, lk.seq_num)
                having
                    count(1) = 1;

                v_fk_similar_incident := seq_gom_dev_similar_incidents_pk.nextval;
                insert into gom_dev_similar_incidents (
                    gom_dev_similar_incidents_id,
                    master_id,
                    revision,
                    event_id,
                    created_date,
                    last_modified_date,
                    how_were_determined,
                    imdrf_codes_annex_a_flag,
                    imdrf_codes_annex_c_flag,
                    md_codes_choice1_code,
                    md_codes_choice1_term,
                    number_based_on,
                    number_based_on_other_narrative,
                    other_in_house_codes,
                    other_in_house_codes_text,
                    other_repg_codes_flag,
                    other_repg_codes_text,
                    root_cause_codes_choice1_code,
                    root_cause_codes_choice1_term,
                    similar_variant,
                    similar_variant_details
                ) values ( v_fk_similar_incident,
                           l_new_master_id,
                           l_revision,
                           v_fk_event,
                           current_timestamp,
                           current_timestamp,
                           case_rec.how_were_determined,
                           case_rec.imdrf_codes_annex_a_flag,
                           case_rec.imdrf_codes_annex_c_flag,
                           case_rec.md_codes_choice1_code,
                           case_rec.md_codes_choice1_term,
                           case_rec.number_based_on,
                           case_rec.number_based_on_other_narrative,
                           case_rec.other_in_house_codes,
                           case_rec.other_in_house_codes_text,
                           case_rec.other_repg_codes_flag,
                           case_rec.other_repg_codes_text,
                           case_rec.root_cause_codes_choice1_code,
                           case_rec.root_cause_codes_choice1_term,
                           case_rec.similar_variant,
                           case_rec.similar_variant_details );

                for event_rec in (
                    select
                        *
                    from
                            json_table ( l_json_text, '$.DEV_SIMILAR_INC[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    nested path '$.GOM_DEV_SI_PERIOD[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            country_sim_dev path '$.COUNTRY_SIM_DEV',
                                            country_sim_inc path '$.COUNTRY_SIM_INC',
                                            eea_ch_tr_sim_dev path '$.EEA_CH_TR_SIM_DEV',
                                            eea_ch_tr_sim_inc path '$.EEA_CH_TR_SIM_INC',
                                            end_date path '$.END_DATE',
                                            period_type_id path '$.PERIOD_TYPE_ID',
                                            start_date path '$.START_DATE',
                                            world_sim_dev path '$.WORLD_SIM_DEV',
                                            world_sim_inc path '$.WORLD_SIM_INC'
                                        )
                                )
                            )
                        i
                    where
                        i.seq_num1 = case_rec.seq_num1
                ) loop
                    begin
                        l_lcrd := length(event_rec.end_date);
                        if ( l_lcrd > 0 ) then
                            if ( l_lcrd = 14 ) then
                                l_end_date := to_date ( event_rec.end_date, 'YYYYMMDDHH24MISS' );
                            elsif ( l_lcrd = 8 ) then
                                l_end_date := to_date ( event_rec.end_date, 'YYYYMMDD' );
                            else
                                event_rec.end_date := null;
                                errorstring := errorstring
                                               || chr(10)
                                               || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                               || event_rec.end_date;

                            end if;

                        end if;

                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                           || event_rec.end_date;

                            event_rec.end_date := null;
                    end;

                    begin
                        l_lcrd := length(event_rec.start_date);
                        if ( l_lcrd > 0 ) then
                            if ( l_lcrd = 14 ) then
                                l_start_date := to_date ( event_rec.start_date, 'YYYYMMDDHH24MISS' );
                            elsif ( l_lcrd = 8 ) then
                                l_start_date := to_date ( event_rec.start_date, 'YYYYMMDD' );
                            else
                                event_rec.start_date := null;
                                errorstring := errorstring
                                               || chr(10)
                                               || 'Valid formats "YYYYMMDDHH24MISS", "YYYYMMDD"  expected for DEV_REPORT_NEXT_DATE: '
                                               || event_rec.start_date;

                            end if;

                        end if;

                    exception
                        when value_error then
                            errorstring := errorstring
                                           || chr(10)
                                           || 'Invalid date value DEV_ADV_EVENT_FROM_DATE: '
                                           || event_rec.start_date;

                            event_rec.start_date := null;
                    end;

                    insert into gom_dev_si_period (
                        gom_dev_si_period_id,
                        master_id,
                        revision,
                        gom_dev_similar_incidents_id,
--                            SEQ_NUM,
                        country_sim_dev,
                        country_sim_inc,
                        created_date,
                        eea_ch_tr_sim_dev,
                        eea_ch_tr_sim_inc,
                        end_date,
                        last_modified_date,
                        period_type_id,
                        start_date,
                        world_sim_dev,
                        world_sim_inc
                    ) values ( seq_gom_dev_si_period_pk.nextval,
                               l_new_master_id,
                               l_revision,
                               v_fk_similar_incident, 
--                            event_rec.SEQ_NUM,
                               event_rec.country_sim_dev,
                               event_rec.country_sim_inc,
                               current_timestamp,
                               event_rec.eea_ch_tr_sim_dev,
                               event_rec.eea_ch_tr_sim_inc,
                               l_end_date,
                               current_timestamp,
                               event_rec.period_type_id,
                               l_start_date,
                               event_rec.world_sim_dev,
                               event_rec.world_sim_inc );

                end loop;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Similar Incident block - DEV_SIMILAR_INC '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
        
        
      /*******************************************************H Block************************************************************************/
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start NARRATIVES_H-block import. Case ID: ' || l_new_master_id);
        begin
            delete from gom_e2br3_h
            where
                    master_id = l_new_master_id
                and revision = l_revision; --Needs to be cleared if the user already opened the form
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.NARRATIVES_H'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            h_1 clob path '$.H_1',
                            h_2 clob path '$.H_2',
                            h_4 clob path '$.H_4',
                            additional_notes clob path '$.ADDITIONAL_NOTES',
                            case_ser_calculated path '$.CASE_SER_CALCULATED'
                        )
                    )
            ) loop
                insert into gom_e2br3_h (
                    id,
                    master_id,
                    revision,
                    h_1,
                    h_2,
                    h_4,
                    additional_notes,
                    seq_num,
                    case_ser_calculated,
                    last_modified_date
                ) values ( gom_e2br3_h_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.h_1,
                           case_rec.h_2,
                           case_rec.h_4,
                           case_rec.additional_notes,
                           case_rec.case_ser_calculated,
               --case_rec.H_2_LOCAL,
               --case_rec.H_4_LOCAL,
                           case_rec.seq_num,
                           current_timestamp );

            end loop;

        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Narrative case summary block - R3 H '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start NARRATIVES_H3-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.NARRATIVES_H3[*]'
                        columns (
                            h_3_r_1a path '$.H_3_R_1A',
                            h_3_r_1b path '$.H_3_R_1B',
                            seq_num path '$.SEQ_NUM',
                            h_3_r_1b_hlgt_code path '$.H_3_R_1B_HLGT_CODE',
                            h_3_r_1b_hlt_code path '$.H_3_R_1B_HLT_CODE',
                            h_3_r_1b_pt_code path '$.H_3_R_1B_PT_CODE',
                            h_3_r_1b_soc_code path '$.H_3_R_1B_SOC_CODE'
                        )
                    )
            ) loop
                insert into gom_e2br3_h_3_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    h_3_r_1a,
                    h_3_r_1b,
                    h_3_r_1b_hlgt_code,
                    h_3_r_1b_hlt_code,
                    h_3_r_1b_pt_code,
                    h_3_r_1b_soc_code,
                    last_modified_date
                ) values ( gom_e2br3_h_3_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.h_3_r_1a,
                           case_rec.h_3_r_1b,
                           case_rec.h_3_r_1b_hlgt_code,
                           case_rec.h_3_r_1b_hlt_code,
                           case_rec.h_3_r_1b_pt_code,
                           case_rec.h_3_r_1b_soc_code,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Sender’s Diagnosis block - R3 H.3.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      -------------------------------------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start NARRATIVES_H5-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.NARRATIVES_H5[*]'
                        columns (
                            h_5_r_1a clob path '$.H_5_R_1A',
                            h_5_r_1b path '$.H_5_R_1B',
                            seq_num path '$.SEQ_NUM',
                            additional_comment_narrative path '$.ADDITIONAL_COMMENT_NARRATIVE',
                            additional_comment_narrative_local path '$.ADDITIONAL_COMMENT_NARRATIVE_LOCAL'
                        )
                    )
            ) loop
                if case_rec.h_5_r_1a is not null then
                    insert into gom_e2br3_h_5_r (
                        id,
                        master_id,
                        revision,
                        seq_num,
                        h_5_r_1a,
                        h_5_r_1b,
                        additional_comment_narrative,
                        additional_comment_narrative_local,
                        last_modified_date
                    ) values ( gom_e2br3_h_5_r_seq.nextval,
                               l_new_master_id,
                               l_revision,
                               case_rec.seq_num,
                               case_rec.h_5_r_1a,
                               case
                                   when length(case_rec.h_5_r_1b) = 3 then 
                     /* Convert to HALO format (2-char iso codes) */
                                       nvl((
                                           select
                                               lv_charval1
                                           from
                                               gom_lv
                                           where
                                                   lv_refid = 521
                                               and(upper(lv_charval3) = upper(case_rec.h_5_r_1b)
                                                   or upper(lv_charval4) = upper(case_rec.h_5_r_1b))
                                               and rownum = 1
                                       ),
                                           case_rec.h_5_r_1b)
                                   else  
                     /* Assume iso 2-char is already provided */
                                       case_rec.h_5_r_1b
                               end,
                               case_rec.additional_comment_narrative,
                               case_rec.additional_comment_narrative_local,
                               current_timestamp );

                end if;
            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in Case Summary and Reporter’s Comments in Native Language block - R3 H.5.r '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
         /******************************************************* Keywords Block************************************************************************/

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start keywords import. Case ID: ' || l_new_master_id);      
 
         /* HLP-6280, 
         Delete existing keywords from case with the same Context as the ones we receive in JSON - this ensures that keywords will be aligned when changed from the source 
         */
        delete from gom_process_master_x_keywords k
        where
                k.master_id = l_new_master_id
            and k.context in (
                select
                    x.context
                from
                        json_table ( l_json_text, '$.KEYWORDS[*]'
                            columns (
                                case_id path '$.CASE_ID',
                                context path '$.CONTEXT',
                                keyword path '$.KEYWORD'
                            )
                        )
                    x
            );
 
         -- Now, re-sync. keywords 
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.KEYWORDS[*]'
                        columns (
                            case_id path '$.CASE_ID',
                            context path '$.CONTEXT',
                            keyword path '$.KEYWORD'
                        )
                    )
            ) loop
                if case_rec.case_id is not null then -- Note that we do NOT update here - existing values are deleted first to support multiple entries of the same keyword
                    gom_add_keywords(
                        p_master_id => l_new_master_id,
                        p_keyword   => case_rec.keyword,
                        p_context   => case_rec.context,
                        p_update    => 0
                    );

                end if;
            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - keywords '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
         /*******************************************************R2 Fields Block************************************************************************/

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start DEVICE_INFO_B_4_K_FDA-block import. Case ID: ' || l_new_master_id);
        declare
            v_fk_prod_id number;
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.DEVICE_INFO_B_4_K_FDA[*]'  -- GOM_E2BFDA_B_4_K_20
                        columns (
                            seq_num path '$.SEQ_NUM',
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            b_4_k_2_4_fda_1a path '$.B_4_K_2_4_FDA_1A',
                            b_4_k_2_4_fda_1b path '$.B_4_K_2_4_FDA_1B',
                            b_4_k_2_fda_5 path '$.B_4_K_2_FDA_5',
                            b_4_k_2_6_fda_1a path '$.B_4_K_2_6_FDA_1A',
                            b_4_k_2_6_fda_1b path '$.B_4_K_2_6_FDA_1B',
                            b_4_k_20_fda_1 path '$.B_4_K_20_FDA_1',    -- 
                            b_4_k_20_fda_2 path '$.B_4_K_20_FDA_2',    -- 
                            b_4_k_20_fda_3 path '$.B_4_K_20_FDA_3',    -- 
                            b_4_k_20_fda_5 path '$.B_4_K_20_FDA_5',    -- 
                            b_4_k_20_fda_6 path '$.B_4_K_20_FDA_6',    -- 
                            b_4_k_20_fda_7 path '$.B_4_K_20_FDA_7',    -- 
                            b_4_k_20_fda_8 path '$.B_4_K_20_FDA_8',    -- 
                            b_4_k_20_fda_9a path '$.B_4_K_20_FDA_9A',
                            b_4_k_20_fda_9b path '$.B_4_K_20_FDA_9B',
                            b_4_k_20_fda_10a path '$.B_4_K_20_FDA_10A',
                            b_4_k_20_fda_10b path '$.B_4_K_20_FDA_10B',
                            b_4_k_20_fda_11a path '$.B_4_K_20_FDA_11A',
                            b_4_k_20_fda_11b path '$.B_4_K_20_FDA_11B',
                            b_4_k_20_fda_12 path '$.B_4_K_20_FDA_12',
                            b_4_k_20_fda_13a path '$.B_4_K_20_FDA_13A',
                            b_4_k_20_fda_13b path '$.B_4_K_20_FDA_13B',
                            b_4_k_20_fda_14_1a path '$.B_4_K_20_FDA_14_1A',
                            b_4_k_20_fda_14_1b path '$.B_4_K_20_FDA_14_1B',
                            b_4_k_20_fda_14_1c path '$.B_4_K_20_FDA_14_1C',
                            b_4_k_20_fda_14_1d path '$.B_4_K_20_FDA_14_1D',
                            b_4_k_20_fda_14_1e path '$.B_4_K_20_FDA_14_1E',
                            b_4_k_20_fda_14_1f path '$.B_4_K_20_FDA_14_1F',
                            b_4_k_20_fda_14_1g path '$.B_4_K_20_FDA_14_1G',
                            b_4_k_20_fda_14_1h path '$.B_4_K_20_FDA_14_1H',
                            b_4_k_20_fda_14_1i path '$.B_4_K_20_FDA_14_1I',
                            b_4_k_20_fda_15 path '$.B_4_K_20_FDA_15',
                            b_4_k_20_fda_20 path '$.B_4_K_20_FDA_20',
                            b_4_k_20_fda_19_1a path '$.B_4_k_20_FDA_19_1A',
                            b_4_k_20_fda_19_1b path '$.B_4_k_20_FDA_19_1B',
                            b_4_k_20_fda_17 path '$.B_4_K_20_FDA_17',
                            b_4_k_20_fda_18_1a path '$.B_4_K_20_FDA_18_1A',
                            b_4_k_20_fda_18_1b path '$.B_4_K_20_FDA_18_1B',
                            b_4_k_20_fda_18_1c path '$.B_4_K_20_FDA_18_1C',
                            b_4_k_20_fda_18_1d path '$.B_4_K_20_FDA_18_1D',
                            b_4_k_20_fda_4a path '$.B_4_K_20_FDA_4A',
                            b_4_k_20_fda_4b path '$.B_4_K_20_FDA_4B',
                            b_4_k_20_fda_4c path '$.B_4_K_20_FDA_4C',
                            b_4_k_20_fda_4d path '$.B_4_K_20_FDA_4D',
                            b_4_k_20_fda_4e path '$.B_4_K_20_FDA_4E'
                        )
                    )
            ) loop
                select
                    lk.id
                into v_fk_prod_id
                from
                    halo.gom_e2br3_g_k lk
                where
                        lk.master_id = l_new_master_id
                    and lk.revision = l_revision
                    and lk.seq_num = case_rec.product_seq_num;

                insert into gom_e2bfda_b_4_k_20 (
                    id,
                    product_id,
                    master_id,
                    revision,
                    seq_num,
                    b_4_k_2_4_fda_1a,
                    b_4_k_2_4_fda_1b,
                    b_4_k_2_fda_5,
                    b_4_k_2_6_fda_1a,
                    b_4_k_2_6_fda_1b,
                    b_4_k_20_fda_1,
                    b_4_k_20_fda_2,
                    b_4_k_20_fda_3,
                    b_4_k_20_fda_4a,
                    b_4_k_20_fda_4b,
                    b_4_k_20_fda_4c,
                    b_4_k_20_fda_4d,
                    b_4_k_20_fda_4e,
                    b_4_k_20_fda_5,
                    b_4_k_20_fda_6,
                    b_4_k_20_fda_7,
                    b_4_k_20_fda_8,
                    b_4_k_20_fda_9a,
                    b_4_k_20_fda_9b,
                    b_4_k_20_fda_10a,
                    b_4_k_20_fda_10b,
                    b_4_k_20_fda_11a,
                    b_4_k_20_fda_11b,
                    b_4_k_20_fda_12,
                    b_4_k_20_fda_13a,
                    b_4_k_20_fda_13b,
                    b_4_k_20_fda_14_1a,
                    b_4_k_20_fda_14_1b,
                    b_4_k_20_fda_14_1c,
                    b_4_k_20_fda_14_1d,
                    b_4_k_20_fda_14_1e,
                    b_4_k_20_fda_14_1f,
                    b_4_k_20_fda_14_1g,
                    b_4_k_20_fda_14_1h,
                    b_4_k_20_fda_14_1i,
                    b_4_k_20_fda_15,
                    b_4_k_20_fda_17,
                    b_4_k_20_fda_18_1a,
                    b_4_k_20_fda_18_1b,
                    b_4_k_20_fda_18_1c,
                    b_4_k_20_fda_18_1d,
                    b_4_k_20_fda_20,
                    last_modified_date
                ) values ( gom_e2bfda_b_4_k_20_seq.nextval,
                           v_fk_prod_id,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.b_4_k_2_4_fda_1a,
                           case_rec.b_4_k_2_4_fda_1b,
                           case_rec.b_4_k_2_fda_5,
                           case_rec.b_4_k_2_6_fda_1a,
                           case_rec.b_4_k_2_6_fda_1b,
                           case_rec.b_4_k_20_fda_1,
                           case_rec.b_4_k_20_fda_2,
                           case_rec.b_4_k_20_fda_3,
                           case_rec.b_4_k_20_fda_4a,
                           case_rec.b_4_k_20_fda_4b,
                           case_rec.b_4_k_20_fda_4c,
                           case_rec.b_4_k_20_fda_4d,
                           case_rec.b_4_k_20_fda_4e,
                           case_rec.b_4_k_20_fda_5,
                           case_rec.b_4_k_20_fda_6,
                           case_rec.b_4_k_20_fda_7,
                           case_rec.b_4_k_20_fda_8,
                           case_rec.b_4_k_20_fda_9a,
                           case_rec.b_4_k_20_fda_9b,
                           case_rec.b_4_k_20_fda_10a,
                           case_rec.b_4_k_20_fda_10b,
                           case_rec.b_4_k_20_fda_11a,
                           case_rec.b_4_k_20_fda_11b,
                           case_rec.b_4_k_20_fda_12,
                           case_rec.b_4_k_20_fda_13a,
                           case_rec.b_4_k_20_fda_13b,
                           case_rec.b_4_k_20_fda_14_1a,
                           case_rec.b_4_k_20_fda_14_1b,
                           case_rec.b_4_k_20_fda_14_1c,
                           case_rec.b_4_k_20_fda_14_1d,
                           case_rec.b_4_k_20_fda_14_1e,
                           case_rec.b_4_k_20_fda_14_1f,
                           case_rec.b_4_k_20_fda_14_1g,
                           case_rec.b_4_k_20_fda_14_1h,
                           case_rec.b_4_k_20_fda_14_1i,
                           case_rec.b_4_k_20_fda_15,
                           case_rec.b_4_k_20_fda_17,
                           case_rec.b_4_k_20_fda_18_1a,
                           case_rec.b_4_k_20_fda_18_1b,
                           case_rec.b_4_k_20_fda_18_1c,
                           case_rec.b_4_k_20_fda_18_1d,
                           case_rec.b_4_k_20_fda_20,
                           current_timestamp );

                update gom_e2br3_g_k
                set
                    product_type = 4
                where
                        master_id = l_new_master_id
                    and revision = l_revision
                    and id = v_fk_prod_id;

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R2 tables - GOM_E2BFDA_B_4_K_20 '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
      ---------------------------------------------------- 
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start DEVICE_CODE_B_4_K_20_FDA_19-block import. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.DEVICE_CODE_B_4_K_20_FDA_19[*]'  -- GOM_E2BFDA_B_4_K_20_FDA_19_R
                        columns (
                            product_seq_num path '$.PRODUCT_SEQ_NUM',
                            seq_num path '$.SEQ_NUM',
                            b_4_k_20_fda_19_1a path '$.B_4_K_20_FDA_19_1A',
                            b_4_k_20_fda_19_1b path '$.B_4_K_20_FDA_19_1B'
                        )
                    )
            ) loop
                insert into gom_e2bfda_b_4_k_20_fda_19_r (
                    id,
                    master_id,
                    revision,
                    seq_num,
                    product_id,
                    b_4_k_20_fda_19_1a,
                    b_4_k_20_fda_19_1b,
                    last_modified_date
                ) values ( gom_e2bfda_b_4_k_20_fda_19_r_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           case_rec.seq_num,
                           case_rec.product_seq_num,  -- Changed to parent PRODUCT_SEQ_NUM 
--               ( 
--                  SELECT LK.ID 
--                  FROM   HALO.GOM_E2BR3_G_K LK 
--                  WHERE  LK.MASTER_ID = l_new_master_id 
--                  AND    LK.REVISION = l_revision 
--                  AND    LK.SEQ_NUM = case_rec.PRODUCT_SEQ_NUM 
--               ),     
                           case_rec.b_4_k_20_fda_19_1a,
                           case_rec.b_4_k_20_fda_19_1b,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R2 tables - DEVICE_CODE_B_4_K_20_FDA_19 '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
 
 
    --------------------------------

        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start import of Event listedness. Case ID: ' || l_new_master_id);
        begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.LISTEDNESS[*]'
                        columns (
                            case_id path '$.CASE_ID',
                            event_seq path '$.EVENT_SEQ_NUM',
                            prod_seq path '$.PRODUCT_SEQ_NUM',
                            license_id path '$.LICENSE_ID',
                            datasheet_name path '$.DATASHEET_NAME',
                            listedness path '$.LISTEDNESS'
                        )
                    )
            ) loop
                insert into gom_event_listedness (
                    id,
                    master_id,
                    revision,
                    event_id,
                    product_id,
                    license_id,
                    datasheet_name,
                    assessment,
                    last_modified_date
                ) values ( gom_event_listedness_seq.nextval,
                           l_new_master_id,
                           l_revision,
                           (
                               select
                                   lk.id
                               from
                                   halo.gom_e2br3_e lk
                               where
                                       lk.master_id = l_new_master_id
                                   and lk.revision = l_revision
                                   and lk.seq_num = case_rec.event_seq
                           ),   --Look up EVENT_SEQ_NUM,     
                           (
                               select
                                   lk.id
                               from
                                   halo.gom_e2br3_g_k lk
                               where
                                       lk.master_id = l_new_master_id
                                   and lk.revision = l_revision
                                   and lk.seq_num = case_rec.prod_seq
                           ),   --Look up PROD_SEQ_NUM,   
                           (
                               select
                                   master_id
                               from
                                   gom_process_master
                               where
                                       master_url = case_rec.license_id
                                   and current_revision = 1
                           ), -- Get HALO License ID
                           case_rec.datasheet_name,
                           case_rec.listedness,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' HALO R3 tables - GOM_EVENT_LISTEDNESS '
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

      -------------------------------------------------------------------------------- 

      /*EVENT_ADJUCATION */
        log_debug('GOM_E2BR3_ICSR_DATA_INSERT', 'Start EVENT_ADJUCATION . Case ID: ' || l_new_master_id);
        declare begin
            for case_rec in (
                select
                    *
                from
                    json_table ( l_json_text, '$.EVENT_ADJUCATION[*]'
                        columns (
                            seq_num path '$.SEQ_NUM',
                            event_adjudication_result path '$.EVENT_ADJUDICATION_RESULT',
                            grade path '$.GRADE'
                        )
                    )
            ) loop
                insert into gom_event_adjudication (
                    gom_event_adjudication_id,
                    seq_num,
                    master_id,
                    revision,
                    event_adjudication_result,
                    grade,
                    last_modified_date
                ) values ( seq_gom_event_adjudication_pk.nextval,
                           case_rec.seq_num,
                           l_new_master_id,
                           l_revision,
                           case_rec.event_adjudication_result,
                           case_rec.grade,
                           current_timestamp );

            end loop;
        exception
            when others then
                errorstring := errorstring
                               || chr(10)
                               || ' Import error in EVENT_ADJUCATION'
                               || substr(sqlerrm, 1, 1000);

                log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                          'Case ID: '
                          || l_new_master_id
                          || '. '
                          || errorstring
                          || ' Exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end; 
        
      -------------------------------------------------------------------------------- 
 
      --JIRA HLP-9346

        begin
            gom_add_icsr_wwuid(p_master_id => l_new_master_id);
        end;
 
      -- Pseudo update of patient table to force Patient auto-age trigger to run (at this point, all events are ready, and they are needed to properly calculate the age at onset)
        begin
            update gom_e2br3_d
            set
                d_2_2a = d_2_2a,
                last_modified_date = current_timestamp
            where
                    master_id = l_new_master_id
                and revision = gom_current_prec_revision(l_new_master_id);

        end;

        p_new_master_id := l_new_master_id;
        p_presigned_url_list := l_presigned_url_list;
        p_presigned_filename_list := l_presigned_filename_list;
        dbms_lob.freetemporary(l_presigned_url_list);
        dbms_lob.freetemporary(l_presigned_filename_list);
        dbms_lob.freetemporary(l_source_file_blob); 
 
      -- Push to task (and auto-complete, handled in the intake proc below) IF updating, 
      -- and a workflow target type is NOT provided by the caller (if provided, the caller handles the routing)   
        if
            l_wf_task_id is not null
            and p_wf_task_id is null
            and l_dml_type != 'UPDATE'
        then
            sdb_wf_new_task_instance(
                task_id           => l_wf_task_id,
                workflow_id       => null,
                processrecord_id  => l_new_master_id,
                prec_revision     => 1,
                v_instance_id_out => l_wf_task_instance_id,
                p_run_automations => 0
            );
        end if;
 
      -- Calculate priority
        gom_calculate_priority(p_master_id => l_new_master_id); 
 
      -- Update sender details (if the record is created manually, before the intake of E2B details, as this is part of the update logic only)  
      -- Receiver is defaulted to the current users org.
        update gom_process_master
        set
            master_orgentity_dest_id = nvl(master_orgentity_dest_id, l_sender),
            master_orgentity_id = nvl(master_orgentity_id, l_receiver)       -- HLP-9370
        where
                current_revision = 1
            and master_id = l_new_master_id
            and ( master_orgentity_dest_id is null
                  or master_orgentity_id is null );

        begin
            if
                errorstring is not null
                and ( gom_field_default_value('Add Import Error ICSR TAG', l_new_master_id) is null
                      or gom_field_default_value('Add Import Error ICSR TAG', l_new_master_id) = 'TRUE' )
            then
                gom_add_keywords(
                    p_master_id => l_new_master_id,
                    p_keyword   => 'Import error ICSR',
                    p_context   => 'TAG'
                );
                insert into gom_master_metadata (
                    master_id,
                    master_revision,
                    create_time,
                    dataelement_id,
                    dataelement_name,
                    score,
                    score_type,
                    reason_description,
                    dataelement_value,
                    verified_state
                ) values ( l_new_master_id,
                           l_revision,
                           current_timestamp,
                           (
                               select
                                   nvl(form_element_link.lv_id, 0)
                               from
                                        gom_lv form_element_link
                                   join gom_lv elem on elem.lv_refid = 103
                                                       and elem.lv_numval1 = form_element_link.lv_numval2
                               where
                                       form_element_link.lv_refid = 102
                                   and elem.lv_charval1 = 'Import error'
                           ),
                           'Import error',
                           0,
                           2,
                           'Import Error ICSR',
                           to_clob(errorstring),
                           1 );

            end if;
        end;

        log_info('GOM_E2BR3_ICSR_DATA_INSERT', 'Completed processing of Case ID: '
                                               || l_new_master_id
                                               || '. ');
    exception
        when others then
            errorstring := ' Unknown error, Read ORA- error for more info :'
                           || substr(sqlerrm, 1, 1000);
            log_error('GOM_E2BR3_ICSR_DATA_INSERT',
                      'Case ID: '
                      || l_new_master_id
                      || '. '
                      || errorstring
                      || ' Exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end gom_e2br3_icsr_data_insert;

end icsr_import_xml;
/

