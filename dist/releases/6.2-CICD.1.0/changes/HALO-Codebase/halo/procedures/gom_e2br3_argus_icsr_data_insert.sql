-- liquibase formatted sql
-- changeset HALO:1764324926851 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_e2br3_argus_icsr_data_insert.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_e2br3_argus_icsr_data_insert.sql:null:afdc00a7e8f37d943c70ecd6acd2c70ccd193f36:create

create or replace procedure halo.gom_e2br3_argus_icsr_data_insert (
    p_json_text clob,
    p_masterid  number,
    p_revision  number,
    p_dml_type  varchar2
) as

    v_json_text    clob;
    errorstring    varchar2(2000);
    new_record_id  number;
    v_revision     number;
    v_dml_type     varchar2(10);
    v_workflow_id  number := nvl(
        gom_get_common_profile_value('HALO-Safety Integration Config - ICSR', 'Workflow ID'),
        901
    );
    v_product_id   number;
/****************************************************************************************************** 
--  File Name            : H03_GOM_E2BR3_ARGUS_ICSR_DATA_INSERT.sql 
--  Purpose              : To transform and insert Argus ICSR data into HALO R3 tables  
--  Input                : JSON input, case_master ID, revision, type of operation 
--  Created by           : Shobha Kashyap , 22-May-2020, V1 New File
--  Modified by          : Shobha Kashyap ,08-Jun-2020  - V2, Test Defects has been Addressed and script is updated. defect details has been listed in the Defect tracking record in HALO.
                         : Shobha Kashyap ,10-Jun-2020  -V3, Test Defects has been addresses. 
                           Logic of the code_decode function removed and updated to decode(case_rec.c_1_6,0,'false','true') changed.
                           Logic of the e_i_6a and e_i_6b is updated.
                           Seconds(Duration) conversion log has been updated  for g_k_4_r_6a and g_k_4_r_6b,v_e_i_6a and v_e_i_6b
                           Peter Stroyer Pallesen, 04-oct-2020 v4
                           Update onset- and stop date to handle partial dates
                           
					       Version 4, Peter Stroyer Pallesen, 30-Dec-2020: Added E_I_INTENSITY, updated g_k_2_5 logic (CSSERVICE-134520)
                           
                           Version 5, Peter Stroyer Pallesen, Removed the use of truex 04-05-2021
                           Version 6, 20-06-2021 Peter Stroyer Pallesen, added call to GOM_EVALUATE_INVALID_CRITERIA, add support of H_4 (sender comment) (JIRA-9)
                           Version 7, 24-10-2021 Peter Stroyer Pallesen, JIRA HAL-163, Added coding of product (GOM_E2BR3_G_K.PRODUCT_ID) - DL: Commented out
						   Version 7.1, 02-12-2021 Peter Stroyer Pallesen, JIRA HAL-166, Added D_7_1_R_1B_HLT, D_7_1_R_1B_HLGT, D_7_1_R_1B_SOC, D_7_1_R_1B_PT, E_I_2_1B_PT_CODE, E_I_2_1B_HLGT_CODE, E_I_2_1B_SOC_CODE                                                                                                                     
                           Version 8, 19-03-2022 Peter Stroyer Pallesen, Re-added partial date handle for start- and stop dates (CSSERVICE-133529)
                           Version 9, 20-04-2022 Peter Stroyer Pallesen, JIRA-HLP-2014: updated unblinded logic (change default value to be null for: case_rec.g_k_2_5, '0', 'true', 1, 'false', null)
                           Version 10, 05-07-2022 PSP, Updated logic for pregnany custom tag import JIRA HLP-1349
******************************************************************************************************/
-- C.1 Temp Variables  
    v_c_1_7        varchar2(5);
    v_c_1_9_1      varchar2(5);
    v_c_1_11_1     varchar2(5);
    v_c_1_11_2     varchar2(2000);
    v_c_2_r_2_3    varchar2(500);
    v_c_1_8_2      varchar2(50);
---E.1 Temp Variables  
    v_e_i_3_1      varchar2(5);
    v_e_i_3_2a     varchar2(10);
    v_e_i_3_2b     varchar2(10);
    v_e_i_3_2c     varchar2(10);
    v_e_i_3_2d     varchar2(10);
    v_e_i_3_2e     varchar2(10);
    v_e_i_3_2f     varchar2(10);
    v_e_i_8        varchar2(20);
    v_e_i_5        varchar2(20);
    v_e_i_4        varchar2(20);
    v_e_i_6a       number(20);
    v_e_i_6b       varchar2(20);
----------D TAG Variables  
    v_d_2_1        varchar2(20);
    v_d_6          varchar2(20);
    v_d_7_3        varchar2(20);
    v_d_9_1        varchar2(20);
    v_d_9_3        varchar2(20);
    v_d_10_1       varchar2(20);
    v_d_10_2_1     varchar2(20);
    v_d_10_2_2b    varchar2(20);
    v_d_10_2_2a    varchar2(20);
    v_d_10_3       varchar2(20);
    v_d_1          varchar2(20);
    v_d_10_7_1_r_2 varchar(50);
    v_d_10_7_1_r_4 varchar(50);
    v_d_10_7_1_r_3 varchar(50);
    v_d_10_8_r_4   varchar2(20);
    v_d_10_8_r_5   varchar2(20);
    v_d_7_1_r_2    varchar2(20);
    v_d_7_1_r_4    varchar2(20);
    v_d_7_1_r_3    varchar2(20);
    v_d_8_r_4      varchar2(20);
    v_d_8_r_5      varchar2(20);
-------------------G Variables  
    v_g_k_1        varchar2(20);
    v_g_k_2_5      varchar2(20);
    v_g_k_9_i_3_1b varchar2(20);
    v_g_k_9_i_3_2b varchar2(20);
    v_g_k_9_i_4    varchar2(20);
    v_g_k_4_r_4    varchar2(20);
    v_g_k_4_r_5    varchar2(20);
    v_g_k_4_r_7    varchar2(20);
    v_g_k_4_r_6a   number(20);
    v_g_k_4_r_6b   varchar2(20);
    v_rep_type     varchar2(20);
    v_drug_name    varchar2(50);
begin
    v_json_text := p_json_text;
    new_record_id := p_masterid;
    v_revision := p_revision;
    v_dml_type := p_dml_type;
    gom_e2br3_argus_icsr_transfer_log('Argus ICSR ETL process started :', v_json_text);
/*******************************************************C.1 Block************************************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$'
                    columns (
                        case_id number path '$.CASE_ID',
                        case_num varchar2 path '$.case_num',
                        c_1_1 varchar2 path '$.C_1_1_E2B_WW_NUMBER',
                        c_1_2 varchar2 path '$.C_1_2_CREATE_TIME',
                        c_1_3 number path '$.C_1_3_RPT_TYPE_ID',
                        c_1_4 varchar2 path '$.C_1_4_INIT_REPT_DATE',
                        c_1_5 varchar2 path '$.C_1_5_FOLLOWUP_DATE',
                        c_1_6 varchar2 path '$.C_1_6_1_CLAS',
                        c_1_7 varchar2 path '$.C_1_7_SERIOUS',
                        c_1_8_1 varchar2 path '$.C_1_8_1_REF_NO',
                        c_1_8_2 varchar2 path '$.C_1_8_2_REF_TYPE_ID',
                        c_1_9_1 varchar2 path '$.C_1_9_1_REF_TYPE_ID',
                        c_1_11_1a varchar2 path '$.C_1_11_1_amendment',
                        c_1_11_2aj varchar2 path '$.C_1_11_2_amendment_just',
                        c_1_11_1n varchar2 path '$.C_1_11_1_NULLIFY',
                        c_1_11_2nj varchar2 path '$.C_1_11_2_nullify_just',
                        c_5_2 varchar2 path '$.C_5_2_STUDY_DESC',
                        c_5_3 varchar2 path '$.C_5_3_STUDY_NUM',
                        c_5_4 varchar2 path '$.C_5_4_CLASSIFICATION_ID'
                    )
                )
        ) loop ---------------------------------------------/* Transformation Conditions*/------------------------------------------------  
            select
                decode(case_rec.c_1_7, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_c_1_7
            from
                dual;

            if case_rec.c_1_8_2 = 15 then
                v_c_1_8_2 := '1';
            elsif case_rec.c_1_8_2 <> 15 then
                v_c_1_8_2 := '2';
            else
                v_c_1_8_2 := null;
            end if;

            if (
                case_rec.c_1_11_1a = '1'
                and case_rec.c_1_11_1n is null
            ) then
                v_c_1_11_1 := '2';
                v_c_1_11_2 := case_rec.c_1_11_2aj;
            elsif (
                case_rec.c_1_11_1n = '1'
                and case_rec.c_1_11_1a is null
            ) then
                v_c_1_11_1 := '1';
                v_c_1_11_2 := case_rec.c_1_11_2nj;
            else
                v_c_1_11_1 := null;
            end if;

            if case_rec.c_1_9_1 = '12' then
                v_c_1_9_1 := 'true';
            elsif case_rec.c_1_9_1 is null then
                v_c_1_9_1 := 'NI';
            else
                v_c_1_9_1 := null;
            end if;

            if upper(v_dml_type) = 'UPDATE' then
                goto update_block;
            end if;
            << insert_block >> gom_create_new_record(
                p_parent_id      => null,
                p_wf_coreprocess => 1,
                p_org_dest_id    => null,
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => 'Argus Case Number: '
                           || case_rec.case_num
                           || ' Case ID: '
                           || case_rec.case_id,
                p_master_url     => case_rec.case_id,
                p_wf_id          => v_workflow_id,
                p_description    => null,
                p_type           => 100041,
                p_comments       => null,
                p_new_record     => new_record_id
            );

            gom_create_child_record(
                p_child_id        => new_record_id,
                p_page_id         => 14,
                p_child_char255_2 => case_rec.case_num
            );

            << update_block >>
                insert into gom_e2br3_c (
                    master_id,
                    revision,
                    c_1_1,
                    c_1_2,
                    c_1_3,
                    c_1_4,
                    c_1_5,
                    c_1_6_1,
                    c_1_7,
                    c_1_8_1,
                    c_1_8_2,
                    c_1_9_1,
                    c_1_11_1,
                    c_1_11_2,
                    c_5_2,
                    c_5_3,
                    c_5_4
                ) values ( new_record_id,
                           v_revision,
                           case_rec.c_1_1,
                           to_timestamp(replace(case_rec.c_1_2, 'T', ' '),
                                        'YYYY-MM-DD HH24:MI:SS'),
                           gom_e2br3_argus_to_halo_code_decode('REPORT_TYPE', case_rec.c_1_3),
                           to_char(to_date(substr(case_rec.c_1_4, 0, 10),
                                   'YYYY-MM-DD'),
                                   'YYYYMMDD'),
                           to_char(to_date(substr(case_rec.c_1_5, 0, 10),
                                   'YYYY-MM-DD'),
                                   'YYYYMMDD'),
                           decode(case_rec.c_1_6, 0, 'false', 'true'),
                           v_c_1_7,
                           case_rec.c_1_8_1,
                           v_c_1_8_2,
                           v_c_1_9_1,
                           v_c_1_11_1,
                           v_c_1_11_2,
                           case_rec.c_5_2,
                           case_rec.c_5_3,
                           gom_e2br3_argus_to_halo_code_decode('CASE_CLASSIFICATION', case_rec.c_5_4) );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_c '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
--------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.REPORTER_INFO_C_2_R[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        c_2_r_1_1 varchar2 path '$.C_2_R_1_1_PREFIX',
                        c_2_r_1_2 varchar2 path '$.C_2_R_1_2_FIRST_NAME',
                        c_2_r_1_3 varchar2 path '$.C_2_R_1_3_MIDDLE_NAME',
                        c_2_r_1_4 varchar2 path '$.C_2_R_1_4_LAST_NAME',
                        c_2_r_2_1 varchar2 path '$.C_2_R_2_1_INSTITUTION',
                        c_2_r_2_2 varchar2 path '$.C_2_R_2_2_DEPARTMENT',
                        c_2_r_2_3 varchar2 path '$.C_2_R_2_3_ADDRESS',
                        c_2_r_2_3_1 varchar2 path '$.C_2_R_2_3_ADDRESS2',
                        c_2_r_2_4 varchar2 path '$.C_2_R_2_4_CITY',
                        c_2_r_2_5 varchar2 path '$.C_2_R_2_5_STATE',
                        c_2_r_2_6 varchar2 path '$.C_2_R_2_6_POSTCODE',
                        c_2_r_2_7 varchar2 path '$.C_2_R_2_7_PHONE',
                        c_2_r_3 varchar2 path '$.C_2_R_3_COUNTRY_ID',
                        c_2_r_4 varchar2 path '$.C_2_R_4_REPORTER_TYPE',
                        c_2_r_5 varchar2 path '$.C_2_R_5_PRIMARY_CONTACT'
                    )
                )
        ) loop
            v_c_2_r_2_3 := substr(case_rec.c_2_r_2_3
                                  || ' '
                                  || case_rec.c_2_r_2_3_1, 0, 99);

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
                c_2_r_5
            ) values ( new_record_id,
                       v_revision,
                       case_rec.c_2_r_1_1,
                       case_rec.c_2_r_1_2,
                       case_rec.c_2_r_1_3,
                       case_rec.c_2_r_1_4,
                       case_rec.c_2_r_2_1,
                       case_rec.c_2_r_2_2,
                       v_c_2_r_2_3,
                       case_rec.c_2_r_2_4,
                       case_rec.c_2_r_2_5,
                       case_rec.c_2_r_2_6,
                       case_rec.c_2_r_2_7,
                       gom_e2br3_argus_to_halo_code_decode('COUNTRY', case_rec.c_2_r_3),
                       gom_e2br3_argus_to_halo_code_decode('REPORTER_TYPE', case_rec.c_2_r_4),
                       case_rec.c_2_r_5 );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_c_2_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;

    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.CASE_REF_C_1_9[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        c_1_9_1_r_1 varchar2 path '$.C_1_9_1_R_1',
                        c_1_9_1_r_2 varchar2 path '$.C_1_9_1_R_2'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_c_1_9_1_r (
                    master_id,
                    revision,
                    c_1_9_1_r_1,
                    c_1_9_1_r_2
                ) values ( new_record_id,
                           v_revision,
                           case_rec.c_1_9_1_r_1,
                           case_rec.c_1_9_1_r_2 );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_c_1_9_1_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
--------------------------------------------------------------------------------   
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.LITERATURE_INFO_C_4_R[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        c_4_r_1 varchar2 path '$.C_4_R_1'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_c_4_r (
                    master_id,
                    revision,
                    c_4_r_1
                ) values ( new_record_id,
                           v_revision,
                           case_rec.c_4_r_1 );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_c_4_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
-------------------------------------------------------------------------------   
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.STUDY_INFO_C_5_1_R[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        c_5_1_r_1 varchar2 path '$.C_5_1_R_1_REF',
                        c_5_1_r_2 varchar2 path '$.C_5_1_R_2_ID'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_c_5_1_r (
                    master_id,
                    revision,
                    c_5_1_r_1,
                    c_5_1_r_2
                ) values ( new_record_id,
                           v_revision,
                           case_rec.c_5_1_r_1,
                           gom_e2br3_argus_to_halo_code_decode('COUNTRY', case_rec.c_5_1_r_2) );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_c_5_1_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
/*******************************************************D Block STARTS******************************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PATIENT_D'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        d_2_1 varchar2 path '$.D_2_1_PAT_DOB',
                        d_2_1_nf varchar2 path '$.D_2_1_PAT_DOB_NF',
                        d_2_2a varchar2 path '$.D_2_2A_PAT_AGE',
                        d_2_2b varchar2 path '$.D_2_2B_PAT_AGE_UNIT_ID',
                        d_2_2_1a varchar2 path '$.D_2_2_1A_GEST_PERIOD',
                        d_2_2_1b varchar2 path '$.D_2_2_1B_GEST_PERIOD_UNIT',
                        d_2_3 varchar2 path '$.D_2_3_AGE_GROUP_ID',
                        d_3 varchar2 path '$.D_3_WEIGHT_KG',
                        d_4 varchar2 path '$.D_4_HEIGHT_CM',
                        d_5 varchar2 path '$.D_5_GENDER_ID',
                        d_6 varchar2 path '$.D_6_DATE_OF_LMP',
                        d_6_nf varchar2 path '$.D_6_DATE_OF_LMP_NF',
                        date_of_lmp varchar2 path '$.DATE_OF_LMP_RES',
                        d_7_3 varchar2 path '$.D_7_3_CONCOM_THERAPY',
                        d_9_1 varchar2 path '$.D_9_1_DEATH_DATE',
                        death_date_res varchar2 path '$.DEATH_DATE_RES',
                        d_9_1_nf varchar2 path '$.D_9_1_DEATH_DATE_NF',
                        d_9_3 varchar2 path '$.D_9_3_AUTOPSY',
                        d_1 varchar2 path '$.D_1_PAT_INITIALS',
                        d_1_nf varchar2 path '$.D_1_PAT_INITIALS_NF',
                        d_1_1_1 varchar2 path '$.D_1_1_1',
                        d_1_1_2 varchar2 path '$.D_1_1_2',
                        d_1_1_3 varchar2 path '$.D_1_1_3',
                        d_1_1_4 varchar2 path '$.D_1_1_4_PAT_SUBJ_NUM',
                        d_10_1 varchar2 path '$.D_10_1_INITIALS',
                        d_10_1_nf varchar2 path '$.D_10_1_INITIALS_NF',
                        d_10_2_1 varchar2 path '$.D_10_2_1_DOB',
                        dob_res varchar2 path '$.DOB_RES',
                        d_10_2_1_nf varchar2 path '$.D_10_2_1_DOB_NF',
                        d_10_2_2a varchar2 path '$.D_10_2_2A',
                        d_10_2_2b varchar2 path '$.D_10_2_2B',
                        d_10_3 varchar2 path '$.D_10_3',
                        d_10_3_nf varchar2 path '$.D_10_3_NF',
                        date_of_lmp_res1 number path '$.DATE_OF_LMP_RES1',
                        d_10_4 varchar2 path '$.D_10_4',
                        d_10_5 varchar2 path '$.D_10_5',
                        d_10_6 varchar2 path '$.D_10_6',
                        pregnant varchar2 path '$.PAT_STAT_PREG'
                    )
                )
        ) loop
            if case_rec.d_1 is null then
                v_d_1 := case_rec.d_1_nf;
            elsif case_rec.d_1 is not null then
                v_d_1 := case_rec.d_1;
            else
                v_d_1 := null;
            end if;

            if case_rec.d_2_1 is null then
                v_d_2_1 := case_rec.d_2_1_nf;
            elsif case_rec.d_2_1 is not null then
                v_d_2_1 := to_char(to_date(substr(case_rec.d_2_1, 0, 10),
        'YYYY-MM-DD'),
                                   'YYYYMMDD');
            else
                v_d_2_1 := null;
            end if;

            if case_rec.d_6 is null then
                v_d_6 := case_rec.d_6_nf;
            elsif
                case_rec.d_6 is not null
                and case_rec.date_of_lmp = 8
            then
                v_d_6 := to_char(to_date(substr(case_rec.d_6, 0, 10),
        'YYYY-MM-DD'),
                                 'YYYYMMDD');
            elsif
                case_rec.d_6 is not null
                and case_rec.date_of_lmp = 7
            then
                v_d_6 := to_char(to_date(substr(case_rec.d_6, 0, 7),
        'YYYY-MM-DD'),
                                 'YYYYMM');
            elsif
                case_rec.d_6 is not null
                and case_rec.date_of_lmp = 5
            then
                v_d_6 := to_char(to_date(substr(case_rec.d_6, 0, 4),
        'YYYY-MM-DD'),
                                 'YYYY');
            else
                v_d_6 := null;
            end if;

            if case_rec.d_9_1 is null then
                v_d_9_1 := case_rec.d_9_1_nf;
            elsif
                case_rec.d_9_1 is not null
                and case_rec.death_date_res = '8'
            then
                v_d_9_1 := to_char(to_date(substr(case_rec.d_9_1, 0, 10),
        'YYYY-MM-DD'),
                                   'YYYYMMDD');
            elsif
                case_rec.d_9_1 is not null
                and case_rec.death_date_res = '7'
            then
                v_d_9_1 := to_char(to_date(substr(case_rec.d_9_1, 0, 7),
        'YYYY-MM-DD'),
                                   'YYYYMM');
            elsif
                case_rec.d_9_1 is not null
                and case_rec.death_date_res = '5'
            then
                v_d_9_1 := to_char(to_date(substr(case_rec.d_9_1, 0, 4),
        'YYYY-MM-DD'),
                                   'YYYY');
            else
                v_d_9_1 := null;
            end if;

            if case_rec.d_10_1 is null then
                v_d_10_1 := case_rec.d_10_1_nf;
            elsif case_rec.d_10_1 is not null then
                v_d_10_1 := case_rec.d_10_1;
            else
                v_d_10_1 := null;
            end if;

            if case_rec.d_10_2_1 is null then
                v_d_10_2_1 := case_rec.d_10_2_1_nf;
            elsif
                case_rec.d_10_2_1 is not null
                and case_rec.dob_res = '8'
            then
                v_d_10_2_1 := to_char(to_date(substr(case_rec.d_10_2_1, 0, 10),
        'YYYY-MM-DD'),
                                      'YYYYMMDD');
            elsif
                case_rec.d_10_2_1 is not null
                and case_rec.dob_res = '7'
            then
                v_d_10_2_1 := to_char(to_date(substr(case_rec.d_10_2_1, 0, 7),
        'YYYY-MM-DD'),
                                      'YYYYMM');
            elsif
                case_rec.d_10_2_1 is not null
                and case_rec.dob_res = '5'
            then
                v_d_10_2_1 := to_char(to_date(substr(case_rec.d_10_2_1, 0, 4),
        'YYYY-MM-DD'),
                                      'YYYY');
            else
                v_d_10_2_1 := null;
            end if;

            if case_rec.d_10_2_2a is not null then
                v_d_10_2_2b := 'a';
            else
                v_d_10_2_2b := null;
            end if;

            if case_rec.d_10_3 is null then
                v_d_10_3 := case_rec.d_10_3_nf;
            elsif
                case_rec.d_10_3 is not null
                and case_rec.date_of_lmp_res1 = '8'
            then
                v_d_10_3 := to_char(to_date(substr(case_rec.d_10_3, 0, 10),
        'YYYY-MM-DD'),
                                    'YYYYMMDD');
            elsif
                case_rec.d_10_3 is not null
                and case_rec.date_of_lmp_res1 = '7'
            then
                v_d_10_3 := to_char(to_date(substr(case_rec.d_10_3, 0, 7),
        'YYYY-MM-DD'),
                                    'YYYYMM');
            elsif
                case_rec.d_10_3 is not null
                and case_rec.date_of_lmp_res1 = '5'
            then
                v_d_10_3 := to_char(to_date(substr(case_rec.d_10_3, 0, 4),
        'YYYY-MM-DD'),
                                    'YYYY');
            else
                v_d_10_3 := null;
            end if;

            select
                decode(case_rec.d_7_3, '1', 'true')
            into v_d_7_3
            from
                dual;

            select
                decode(case_rec.d_9_3, '12', 'ASKU', '8', 'true',
                       '9', 'true', '10', 'true', '0',
                       null, '4', 'false')
            into v_d_9_3
            from
                dual;

            insert into gom_e2br3_d (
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
                d_10_6
            ) values ( new_record_id,
                       v_revision,
                       v_d_2_1,
                       case_rec.d_2_2a,
                       gom_e2br3_argus_to_halo_code_decode('AGE_UNITS', case_rec.d_2_2b),
                       case_rec.d_2_2_1a,
                       gom_e2br3_argus_to_halo_code_decode('GESTATION_PERIOD', case_rec.d_2_2_1b),
                       gom_e2br3_argus_to_halo_code_decode('AGE_GROUPS', case_rec.d_2_3),
                       to_number(round(case_rec.d_3)),
                       to_number(round(case_rec.d_4)),
                       gom_e2br3_argus_to_halo_code_decode('GENDER', case_rec.d_5),
                       v_d_6,
                       v_d_7_3,
                       v_d_9_1,
                       v_d_9_3,
                       v_d_1,
                       case_rec.d_1_1_1,
                       case_rec.d_1_1_2,
                       case_rec.d_1_1_3,
                       case_rec.d_1_1_4,
                       v_d_10_1,
                       v_d_10_2_1,
                       case_rec.d_10_2_2a,
                       v_d_10_2_2b,
                       v_d_10_3,
                       to_number(round(case_rec.d_10_4)),
                       to_number(round(case_rec.d_10_5)),
                       gom_e2br3_argus_to_halo_code_decode('GENDER', case_rec.d_10_6) );
  
  -- Custom values  
            if case_rec.pregnant is not null then
                gom_add_keywords(
                    p_master_id => new_record_id,
                    p_keyword   =>
                               case case_rec.pregnant
                                   when 0 then
                                       'No'
                                   when 1 then
                                       'Yes'
                                   when 2 then
                                       'Unknown'
                                   when 3 then
                                       'N/A'
                                   else
                                       null
                               end,
                    p_context   => 'PREGNANT',
                    p_update    => 1
                );
            end if;

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
--------------------------------------------------------------------------------    
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PAST_DRUG_D_8_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQNUM',
                        d_8_r_1 varchar2 path '$.D_8_R_1',
                        d_8_r_2a varchar2 path '$.D_8_R_2A_IDENTIFIER_VERSION',
                        d_8_r_2b varchar2 path '$.D_8_R_2B_IDENTIFIER',
                        d_8_r_3a varchar2 path '$.D_8_R_3A_IDENTIFIER_VERSION',
                        d_8_r_3b varchar2 path '$.D_8_R_3B_IDENTIFIER',
                        d_8_r_4 varchar2 path '$.D_8_R_4',
                        d_8_r_4_nf varchar2 path '$.D_8_R_4_NF',
                        d_8_r_5 varchar2 path '$.D_8_R_5',
                        d_8_r_5_nf varchar2 path '$.D_8_R_5_NF',
                        d_8_r_6a varchar2 path '$.D_8_R_6A',
                        d_8_r_6b varchar2 path '$.D_8_R_6B',
                        d_8_r_7a varchar2 path '$.D_8_R_7A',
                        d_8_r_7b varchar2 path '$.D_8_R_7B'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                if case_rec.d_8_r_4 is null then
                    v_d_8_r_4 := case_rec.d_8_r_4_nf;
                elsif case_rec.d_8_r_4 is not null then
                    v_d_8_r_4 := to_char(to_date(substr(case_rec.d_8_r_4, 0, 10),
        'YYYY-MM-DD'),
                                         'YYYYMMDD');
                else
                    v_d_8_r_4 := null;
                end if;

                if case_rec.d_8_r_5 is null then
                    v_d_8_r_5 := case_rec.d_8_r_5_nf;
                elsif case_rec.d_8_r_5 is not null then
                    v_d_8_r_5 := to_char(to_date(substr(case_rec.d_8_r_5, 0, 10),
        'YYYY-MM-DD'),
                                         'YYYYMMDD');
                else
                    v_d_8_r_5 := null;
                end if;

                insert into gom_e2br3_d_8_r (
                    master_id,
                    revision,
                    id,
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
                    d_8_r_7b
                ) values ( new_record_id,
                           v_revision,
                           case_rec.seq_num,
                           case_rec.d_8_r_1,
                           case_rec.d_8_r_2a,
                           case_rec.d_8_r_2b,
                           case_rec.d_8_r_3a,
                           case_rec.d_8_r_2b,
                           v_d_8_r_4,
                           v_d_8_r_5,
                           case_rec.d_8_r_6a,
                           case_rec.d_8_r_6b,
                           case_rec.d_8_r_7a,
                           case_rec.d_8_r_7b );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - GOM_E2BR3_D_8_R '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
--------------------------------------------------------------------------------   
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.MED_HIST_D[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        seq_num number path '$.SEQ_NUM',
                        d_10_7_1_r_1a_item_dict varchar2 path '$.D_10_7_1_R_1A_ITEM_DICT',
                        d_10_7_1_r_1b varchar2 path '$.D_10_7_1_R_1B',
                        d_10_7_1_r_2 varchar2 path '$.D_10_7_1_R_2',
                        d_10_7_1_r_2_nf varchar2 path '$.D_10_7_1_R_2_NF',
                        d_10_7_1_r_3 varchar2 path '$.D_10_7_1_R_3',
                        d_10_7_1_r_4 varchar2 path '$.D_10_7_1_R_4',
                        d_10_7_1_r_4_nf varchar2 path '$.D_10_7_1_R_4_NF',
                        d_10_7_1_r_5 varchar2 path '$.D_10_7_1_R_5'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                if case_rec.d_10_7_1_r_2 is null then
                    v_d_10_7_1_r_2 := case_rec.d_10_7_1_r_2_nf;
                elsif case_rec.d_10_7_1_r_2 is not null then
                    v_d_10_7_1_r_2 := to_char(to_date(substr(case_rec.d_10_7_1_r_2, 0, 10),
        'YYYY-MM-DD'),
                                              'YYYYMMDD');
                else
                    v_d_10_7_1_r_2 := null;
                end if;

                if case_rec.d_10_7_1_r_4 is null then
                    v_d_10_7_1_r_4 := case_rec.d_10_7_1_r_4_nf;
                elsif case_rec.d_10_7_1_r_4 is not null then
                    v_d_10_7_1_r_4 := to_char(to_date(substr(case_rec.d_10_7_1_r_4, 0, 10),
        'YYYY-MM-DD'),
                                              'YYYYMMDD');
                else
                    v_d_10_7_1_r_4 := null;
                end if;

                select
                    decode(case_rec.d_10_7_1_r_3, 0, 'false', 1, 'true',
                           2, 'UNK')
                into v_d_10_7_1_r_3
                from
                    dual;

                insert into gom_e2br3_d_10_7_1_r (
                    master_id,
                    revision,
                    id,
                    d_10_7_1_r_1a,
                    d_10_7_1_r_1b,
                    d_10_7_1_r_2,
                    d_10_7_1_r_3,
                    d_10_7_1_r_4,
                    d_10_7_1_r_5
                ) values ( new_record_id,
                           v_revision,
                           case_rec.seq_num,
                           case_rec.d_10_7_1_r_1a_item_dict,
                           to_number(case_rec.d_10_7_1_r_1b),
                           v_d_10_7_1_r_2,
                           v_d_10_7_1_r_3,
                           v_d_10_7_1_r_4,
                           case_rec.d_10_7_1_r_5 );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d_10_7_1_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
--------------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.REL_PAST_HIST_D_10_8[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.PAT_SEQ_NUM',
                        d_10_8_r_1 varchar2 path '$.D_10_8_R_1_CONDITION',
                        d_10_8_r_2a varchar2 path '$.D_10_8_R_2A_IDENTIFIER_VERSION',
                        d_10_8_r_2b varchar2 path '$.D_10_8_R_2B_IDENTIFIER',
                        d_10_8_r_3a varchar2 path '$.D_10_8_R_3A_IDENTIFIER_VERSION',
                        d_10_8_r_3b varchar2 path '$.D_10_8_R_3B_IDENTIFIER',
                        d_10_8_r_4 varchar2 path '$.D_10_8_R_4_START_DATE',
                        d_10_8_r_4_nf varchar2 path '$.D_10_8_R_4_START_DATE_NF',
                        d_10_8_r_5 varchar2 path '$.D_10_8_R_5_STOP_DATE',
                        d_10_8_r_5_nf varchar2 path '$.D_10_8_R_5_STOP_DATE_NF',
                        d_10_8_r_6a varchar2 path '$.D_10_8_R_6A_IND_DICT_ID',
                        d_10_8_r_6b varchar2 path '$.D_10_8_R_6B_IND_LLT_CODE',
                        d_10_8_r_7a varchar2 path '$.D_10_8_R_7A_REACT_DICT_ID',
                        d_10_8_r_7b varchar2 path '$.D_10_8_R_7B_REACT_LLT_CODE'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                if case_rec.d_10_8_r_4 is null then
                    v_d_10_8_r_4 := case_rec.d_10_8_r_4_nf;
                elsif case_rec.d_10_8_r_4 is not null then
                    v_d_10_8_r_4 := to_char(to_date(substr(case_rec.d_10_8_r_4, 0, 10),
        'YYYY-MM-DD'),
                                            'YYYYMMDD');
                else
                    v_d_10_8_r_4 := null;
                end if;

                if case_rec.d_10_8_r_5 is null then
                    v_d_10_8_r_5 := case_rec.d_10_8_r_5_nf;
                elsif case_rec.d_10_8_r_5 is not null then
                    v_d_10_8_r_5 := to_char(to_date(substr(case_rec.d_10_8_r_5, 0, 10),
        'YYYY-MM-DD'),
                                            'YYYYMMDD');
                else
                    v_d_10_8_r_5 := null;
                end if;

                insert into gom_e2br3_d_10_8_r (
                    master_id,
                    revision,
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
                    d_10_8_r_7b
                ) values ( new_record_id,
                           v_revision,
                           case_rec.d_10_8_r_1,
                           case_rec.d_10_8_r_2a,
                           case_rec.d_10_8_r_2b,
                           case_rec.d_10_8_r_3a,
                           case_rec.d_10_8_r_3b,
                           v_d_10_8_r_4,
                           v_d_10_8_r_5,
                           case_rec.d_10_8_r_6a,
                           case_rec.d_10_8_r_6b,
                           case_rec.d_10_8_r_7a,
                           case_rec.d_10_8_r_7b );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d_10_8_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
------------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PAT_HIST_D_7_1[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQ_NUM',
                        d_7_1_r_1a varchar2 path '$.D_7_1_R_1A_ITEM_DICT',
                        d_7_1_r_1b varchar2 path '$.D_7_1_R_1B',
                        d_7_1_r_2 varchar2 path '$.D_7_1_R_2',
                        d_7_1_r_2_nf varchar2 path '$.D_7_1_R_2_NF',
                        d_7_1_r_3 varchar2 path '$.D_7_1_R_3',
                        d_7_1_r_4 varchar2 path '$.D_7_1_R_4',
                        d_7_1_r_4_nf varchar2 path '$.D_7_1_R_4_NF',
                        d_7_1_r_5 varchar2 path '$.D_7_1_R_5',
                        d_7_1_r_6 varchar2 path '$.D_7_1_R_6',
                        d_7_1_r_1b_pt_code varchar2 path '$.D_7_1_R_1B_PT_CODE',
                        d_7_1_r_1b_hlt_code varchar2 path '$.D_7_1_R_1B_HLT_CODE',
                        d_7_1_r_1b_hlgt_code varchar2 path '$.D_7_1_R_1B_HLGT_CODE',
                        d_7_1_r_1b_soc_code varchar2 path '$.D_7_1_R_1B_SOC_CODE'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                if case_rec.d_7_1_r_2 is null then
                    v_d_7_1_r_2 := case_rec.d_7_1_r_2_nf;
                elsif case_rec.d_7_1_r_2 is not null then
                    v_d_7_1_r_2 := to_char(to_date(substr(case_rec.d_7_1_r_2, 0, 10),
        'YYYY-MM-DD'),
                                           'YYYYMMDD');
                else
                    v_d_7_1_r_2 := null;
                end if;

                if case_rec.d_7_1_r_4 is null then
                    v_d_7_1_r_4 := case_rec.d_7_1_r_4_nf;
                elsif case_rec.d_7_1_r_4 is not null then
                    v_d_7_1_r_4 := to_char(to_date(substr(case_rec.d_7_1_r_4, 0, 10),
        'YYYY-MM-DD'),
                                           'YYYYMMDD');
                else
                    v_d_7_1_r_4 := null;
                end if;

                if case_rec.d_7_1_r_3 = '1' then
                    v_d_7_1_r_3 := 'true';
                elsif case_rec.d_7_1_r_3 = '0' then
                    v_d_7_1_r_3 := 'false';
                elsif case_rec.d_7_1_r_3 = '2' then
                    v_d_7_1_r_3 := 'UNK';
                else
                    v_d_7_1_r_3 := null;
                end if;

                insert into gom_e2br3_d_7_1_r (
                    master_id,
                    revision,
                    id,
                    d_7_1_r_1a,
                    d_7_1_r_1b,
                    d_7_1_r_2,
                    d_7_1_r_3,
                    d_7_1_r_4,
                    d_7_1_r_5,
                    d_7_1_r_6,
                    d_7_1_r_1b_pt_code,
                    d_7_1_r_1b_hlt_code,
                    d_7_1_r_1b_hlgt_code,
                    d_7_1_r_1b_soc_code
                ) values ( new_record_id,
                           v_revision,
                           case_rec.seq_num,
                           case_rec.d_7_1_r_1a,
                           case_rec.d_7_1_r_1b, 
    -- verify if this inserts
                           v_d_7_1_r_2,
                           v_d_7_1_r_3,
                           v_d_7_1_r_4,
                           case_rec.d_7_1_r_5,
                           case_rec.d_7_1_r_6,
                           case_rec.d_7_1_r_1b_pt_code,
                           case_rec.d_7_1_r_1b_hlt_code,
                           case_rec.d_7_1_r_1b_hlgt_code,
                           case_rec.d_7_1_r_1b_soc_code );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d_7_1_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
--------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.DEATH_INFO_D_9_2_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQ_NUM_DEATH_DETAILS',
                        d_9_2_r_1a varchar2 path '$.D_9_2_R_1A_CAUSE_DICT',
                        d_9_2_r_1b varchar2 path '$.D_9_2_R_1B_LLT_CODE',
                        d_9_2_r_2 varchar2 path '$.D_9_2_R_2_REPTD'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_d_9_2_r (
                    master_id,
                    revision,
                    d_9_2_r_1a,
                    d_9_2_r_1b,
                    d_9_2_r_2
                ) values ( new_record_id,
                           v_revision,
                           case_rec.d_9_2_r_1a,
                           case_rec.d_9_2_r_1b,
                           case_rec.d_9_2_r_2 );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d_9_2_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
-------------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.DEATH_INFO_D_9_4_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQ_NUM_DEATH_DETAILS',
                        d_9_4_r_1a varchar2 path '$.D_9_4_R_1A_CAUSE_DICT',
                        d_9_4_r_1b varchar2 path '$.D_9_4_R_1B_LLT_CODE',
                        d_9_4_r_2 varchar2 path '$.D_9_4_R_2_REPTD'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_d_9_4_r (
                    master_id,
                    revision,
                    d_9_4_r_1a,
                    d_9_4_r_1b,
                    d_9_4_r_2
                ) values ( new_record_id,
                           v_revision,
                           case_rec.d_9_4_r_1a,
                           case_rec.d_9_4_r_1b,
                           case_rec.d_9_4_r_2 );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_d_9_4_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
/*******************************************************D Block ENDS******************************************************************/
/*******************************************************E Block STARTS****************************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.EVENTS[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        seq_num number path '$.EVENT_SEQ_NUM',
                        e_i_1_1b number path '$.E_I_1_1B_LANGUAGE_ID',
                        e_i_1_2 varchar2 path '$.E_I_1_2_DESC_REPTD',
                        e_i_2_1a varchar2 path '$.E_I_2_1A_DICT_ID',
                        e_i_2_1b varchar2 path '$.E_I_2_1B_INC_CODE',
                        e_i_2_1b_pt_code path '$.E_I_2_1B_PT_CODE',
                        e_i_2_1b_hlt_code path '$.E_I_2_1B_HLT_CODE',
                        e_i_2_1b_hlgt_code path '$.E_I_2_1B_HLGT_CODE',
                        e_i_2_1b_soc_code path '$.E_I_2_1B_SOC_CODE',
                        e_i_3_1 varchar2 path '$.E_I_3_1_RPT_SERIOUS',
                        case_serious varchar2 path '$.CASE_SERIOUS',
                        e_i_3_2a varchar2 path '$.E_I_3_2A_SC_DEATH',
                        e_i_3_2b varchar2 path '$.E_I_3_2B_SC_THREAT',
                        e_i_3_2c varchar2 path '$.E_I_3_2C_SC_HOSP',
                        e_i_3_2d varchar2 path '$.E_I_3_2D_SC_DISABLE',
                        e_i_3_2e varchar2 path '$.E_I_3_2E_SC_CONG_ANOM',
                        e_i_3_2f varchar2 path '$.E_I_3_2F_SC_OTHER_MED_SERIOUS_SC_INT_REQ',
                        e_i_3_2f_1 varchar2 path '$.E_I_3_2f_med_serious',
                        e_i_3_2f_2 varchar2 path '$.E_I_3_2F_SC_INT_REQ',
                        e_i_4 varchar2 path '$.E_I_4_ONSET',
                        e_i_4_nf varchar2 path '$.E_I_4_ONSET_NF',
                        e_i_5 varchar2 path '$.E_I_5_STOP_DATE',
                        e_i_5_nf varchar2 path '$.E_I_5_STOP_DATE_NF',
                        e_i_6a varchar2 path '$.E_I_6A_DURATION_SECONDS',
                        e_i_6b varchar2 path '$.E_I_6B_DURATION_UNIT_E2B',
                        e_i_7 varchar2 path '$.E_I_7_EVT_OUTCOME_ID',
                        e_i_8 varchar2 path '$.E_I_8_MEDICAL_CONFIRM',
                        e_i_9 varchar2 path '$.E_I_9_COUNTRY_OCCURED_ID',
                        e_i_1_1a varchar2 path '$.E_I_1_1A_DESC_REPTD_J',
                        e_i_intensity varchar2 path '$.E_I_INTENSITY',
                        e_i_onset_latency varchar2 path '$.E_I_ONSET_LATENCY'
                    )
                )
        ) loop
            if (
                case_rec.e_i_3_1 = '1'
                and case_rec.case_serious = '1'
            ) then
                v_e_i_3_1 := '3';
            elsif (
                case_rec.e_i_3_1 = '1'
                and case_rec.case_serious = '0'
            ) then
                v_e_i_3_1 := '1';
            elsif (
                case_rec.e_i_3_1 = '0'
                and case_rec.case_serious = '1'
            ) then
                v_e_i_3_1 := '4';
            elsif (
                case_rec.e_i_3_1 = '0'
                and case_rec.case_serious = '0'
            ) then
                v_e_i_3_1 := '2';
            else
                v_e_i_3_1 := null;
            end if;

            if ( case_rec.e_i_3_2f = '1'
            or case_rec.e_i_3_2f_1 = '1'
            or case_rec.e_i_3_2f_2 = '1' ) then
                v_e_i_3_2f := 'true';
            elsif ( case_rec.e_i_3_2f = '0'
            or case_rec.e_i_3_2f_1 = '0'
            or case_rec.e_i_3_2f_2 = '0' ) then
                v_e_i_3_2f := 'false';
            elsif (
                case_rec.e_i_3_2f is null
                and case_rec.e_i_3_2f_1 is null
                and case_rec.e_i_3_2f_2 is null
            ) then
                v_e_i_3_2f := null;
            else
                v_e_i_3_2f := 'NI';
            end if;
-- start and stop dates (partial dates)
            v_e_i_4 := nvl(case_rec.e_i_4, case_rec.e_i_4_nf);
            v_e_i_5 := nvl(case_rec.e_i_5, case_rec.e_i_5_nf);
            select
                case_rec.e_i_6a
            into v_e_i_6a
            from
                dual;

            if v_e_i_6a is null then
                v_e_i_6a := null;
            elsif v_e_i_6a >= 60 then
                v_e_i_6a := v_e_i_6a / 60;
                v_e_i_6b := 'min';
                if v_e_i_6a >= 60 then
                    v_e_i_6a := v_e_i_6a / 60;
                    v_e_i_6b := 'h';
                    if v_e_i_6a >= 24 then
                        v_e_i_6a := v_e_i_6a / 24;
                        v_e_i_6b := 'd';
                        if v_e_i_6a >= 7 then
                            v_e_i_6a := v_e_i_6a / 7;
                            v_e_i_6b := 'wk';
                        end if;

                    end if;

                end if;

            end if;

            select
                decode(case_rec.e_i_3_2a, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_e_i_3_2a
            from
                dual;

            select
                decode(case_rec.e_i_3_2b, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_e_i_3_2b
            from
                dual;

            select
                decode(case_rec.e_i_3_2c, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_e_i_3_2c
            from
                dual;

            select
                decode(case_rec.e_i_3_2d, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_e_i_3_2d
            from
                dual;

            select
                decode(case_rec.e_i_3_2e, 0, 'false', 1, 'true',
                       2, 'NI')
            into v_e_i_3_2e
            from
                dual;

            select
                decode(case_rec.e_i_8, 0, 'false', 1, 'true',
                       null, null)
            into v_e_i_8
            from
                dual;

            insert into gom_e2br3_e (
                master_id,
                revision,
                id,
                e_i_1_1b,
                e_i_1_2,
                e_i_2_1a,
                e_i_2_1b,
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
                e_i_intensity,
                e_i_onset_latency,
                e_i_2_1b_pt_code,
                e_i_2_1b_hlt_code,
                e_i_2_1b_hlgt_code,
                e_i_2_1b_soc_code
            ) values ( new_record_id,
                       v_revision,
                       case_rec.seq_num,
                       case_rec.e_i_1_1b,
                       case_rec.e_i_1_2,
                       case_rec.e_i_2_1a,
                       case_rec.e_i_2_1b,
                       v_e_i_3_1,
                       v_e_i_3_2a,
                       v_e_i_3_2b,
                       v_e_i_3_2c,
                       v_e_i_4,
                       v_e_i_5,
                       v_e_i_6a,
                       v_e_i_6b,
                       gom_e2br3_argus_to_halo_code_decode('EVENT_OUTCOME', case_rec.e_i_7),
                       v_e_i_8,
                       v_e_i_3_2d,
                       v_e_i_3_2e,
                       v_e_i_3_2f,
                       gom_e2br3_argus_to_halo_code_decode('COUNTRY', case_rec.e_i_9),
                       case_rec.e_i_intensity,
                       case_rec.e_i_onset_latency,
                       case_rec.e_i_2_1b_pt_code,
                       case_rec.e_i_2_1b_hlt_code,
                       case_rec.e_i_2_1b_hlgt_code,
                       case_rec.e_i_2_1b_soc_code );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_E '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
/**********************************************E Block ENDS*****************************************************/
/**********************************************G Block *****************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PRODUCT_G_K[*]'
                    columns (
                        seq_num varchar2 path '$.SEQ_NUM',
                        product_id number path '$.PRODUCT_ID',
                        g_k_1 varchar2 path '$.G_K_1_DRUG_TYPE',
                        g_k_1_sdrug varchar2 path '$.G_K_1_SDRUG_NOT_ADMIN',
                        g_k_1_int varchar2 path '$.G_K_1_INTERACTION',
                        g_k_2_2 varchar2 path '$.G_K_2_2_PRODUCT_NAME',
                        g_k_2_2_studydrug varchar2 path '$.G_K_2_2_STUDY_DRUG_NAME',
                        rpt_type_id varchar2 path '$.RPT_TYPE_ID',
                        g_k_2_4 varchar2 path '$.G_K_2_4_OBTAIN_DRUG_COUNTRY_ID',
                        g_k_2_5 varchar2 path '$.G_K_2_5_DRUG_CODE',
                        g_k_3_1 varchar2 path '$.G_K_3_1_LIC_NUM',
                        g_k_3_2 varchar2 path '$.G_K_3_2_LIC_COUNTRY',
                        g_k_3_3 varchar2 path '$.G_K_3_3_MANU_NAME',
                        g_k_5a varchar2 path '$.G_K_5A_CUMM_DOSE',
                        g_k_5b varchar2 path '$.G_K_5B_CUMM_DOSE_UNIT',
                        g_k_6a varchar2 path '$.G_K_6A_EXPOSURE',
                        g_k_6b varchar2 path '$.G_K_6B_EXPOSURE_UNIT_ID',
                        g_k_8 varchar2 path '$.G_K_8_ACT_TAKEN_ID'
                    )
                )
        ) loop
            if
                case_rec.g_k_1 = 1
                and case_rec.g_k_1_int = 1
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            then
                v_g_k_1 := 3;
            elsif (
                case_rec.g_k_1 = '1'
                and case_rec.g_k_1_int = '0'
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := '1';
            elsif (
                case_rec.g_k_1 = '1'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := '1';
            elsif (
                case_rec.g_k_1 = '1'
                and case_rec.g_k_1_int = '0'
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := '4';
            elsif (
                case_rec.g_k_1 = '1'
                and case_rec.g_k_1_int = '1'
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := '4';
            elsif (
                case_rec.g_k_1 = '1'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := '4';
            elsif (
                case_rec.g_k_1 = '2'
                and case_rec.g_k_1_int = '1'
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := '3';
            elsif (
                case_rec.g_k_1 = '2'
                and case_rec.g_k_1_int = '0'
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := '2';
            elsif (
                case_rec.g_k_1 = '2'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := '2';
            elsif (
                case_rec.g_k_1 = '2'
                and case_rec.g_k_1_int = '0'
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := '4';
            elsif (
                case_rec.g_k_1 = '2'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := '4';
            elsif (
                case_rec.g_k_1 = '3'
                and case_rec.g_k_1_int = '1'
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := null;
            elsif (
                case_rec.g_k_1 = '3'
                and case_rec.g_k_1_int = '0'
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := null;
            elsif (
                case_rec.g_k_1 = '3'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and ( case_rec.g_k_1_sdrug is null
                      or case_rec.g_k_1_sdrug = 0 )
            ) then
                v_g_k_1 := null;
            elsif (
                case_rec.g_k_1 = '3'
                and ( case_rec.g_k_1_int = '2'
                or case_rec.g_k_1_int is null )
                and case_rec.g_k_1_sdrug = '1'
            ) then
                v_g_k_1 := null;
            else
                v_g_k_1 := null;
            end if;

            select
                decode(case_rec.g_k_2_5, '0', 'true', 1, 'false',
                       null)
            into v_g_k_2_5
            from
                dual;

            select
                argus_to_halo_code_decode('REPORT_TYPE', case_rec.rpt_type_id)
            into v_rep_type
            from
                dual;

            if v_rep_type = 2 then
                v_drug_name := case_rec.g_k_2_2_studydrug;
            else
                v_drug_name := case_rec.g_k_2_2;
            end if;

            v_product_id := null;
--begin
--        select master_id into v_product_id 
--            from gom_process_master prod 
--                left join gom_process_child prod_detail on prod_detail.child_id = prod.master_id and prod_detail.child_revision = prod.revision 
--                where nvl(prod.master_deactivated,0)=0 and prod.current_revision = 1 and prod.master_wf_id = 721 -- Products
--            /* Match on product id against safety database ID */ 
--            and prod_detail.child_char255_5 = to_char(case_rec.product_id); 
--            
--            exception when others then v_product_id := null; -- No product found / multiple records found > Do not auto-code 
--end;
            insert into gom_e2br3_g_k (
                master_id,
                revision,
                id,
                g_k_1,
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
                g_k_8
  --product_id
            ) values ( new_record_id,
                       v_revision,
                       case_rec.seq_num,
                       v_g_k_1,
                       v_drug_name,
                       gom_e2br3_argus_to_halo_code_decode('COUNTRY', case_rec.g_k_2_4),
                       v_g_k_2_5,
                       case_rec.g_k_3_1,
                       gom_e2br3_argus_to_halo_code_decode('COUNTRY', case_rec.g_k_3_2),
                       case_rec.g_k_3_3,
                       case_rec.g_k_5a,
                       gom_e2br3_argus_to_halo_code_decode('DOSE_UNITS', case_rec.g_k_5b),
                       case_rec.g_k_6a,
                       gom_e2br3_argus_to_halo_code_decode('AGE_UNITS', case_rec.g_k_6b),
                       gom_e2br3_argus_to_halo_code_decode('ACTION_TAKEN', case_rec.g_k_8)
    --v_product_id
                        );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_g_k '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
--------------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.INGR_G_K_2_3_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQNUM',
                        g_k_2_3_r_1 varchar2 path '$.G_K_2_3_R_1',
                        g_k_2_3_r_3a varchar2 path '$.G_K_2_3_R_3A',
                        g_k_2_3_r_3b varchar2 path '$.G_K_2_3_R_3B'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_g_k_2_3_r (
                    master_id,
                    revision,
                    g_k_2_3_r_1,
                    g_k_2_3_r_3a,
                    g_k_2_3_r_3b,
                    product_id
                ) values ( new_record_id,
                           v_revision,
                           case_rec.g_k_2_3_r_1,
                           case_rec.g_k_2_3_r_3a,
                           gom_e2br3_argus_to_halo_code_decode('STRENGTH_UNITS', case_rec.g_k_2_3_r_3b),
                           case_rec.seq_num );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - GOM_E2BR3_G_K_2_3_R '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--dbms_output.put_line(errorstring);  
    end;
-------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PROD_INDICATION_G_K_7_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQNUM',
                        g_k_2_2_product_name varchar2 path '$.G_K_2_2_PRODUCT_NAME',
                        g_k_7_r_1_ind_reptd varchar2 path '$.G_K_7_R_1_IND_REPTD',
                        g_k_7_r_2a_ind_dict_code varchar2 path '$.G_K_7_R_2A_IND_DICT_CODE',
                        g_k_7_r_2b_llt_code varchar2 path '$.G_K_7_R_2B_LLT_CODE'
                    )
                )
        ) loop
            insert into gom_e2br3_g_k_7_r (
                master_id,
                revision,
                product_id,
                g_k_7_r_1,
                g_k_7_r_2a,
                g_k_7_r_2b
            ) values ( new_record_id,
                       v_revision,
                       case_rec.seq_num,
                       case_rec.g_k_7_r_1_ind_reptd,
                       case_rec.g_k_7_r_2a_ind_dict_code,
                       case_rec.g_k_7_r_2b_llt_code );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_g_k_7_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
---------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.PRODUCT_G_4_K[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQ_NUM',
                        g_k_4_r_10_1_route varchar2 path '$.G_K_4_R_10_1_ROUTE',
                        g_k_4_r_11_1_pat_route varchar2 path '$.G_K_4_R_11_1_PAT_ROUTE',
                        g_k_4_r_1a_dose number path '$.G_K_4_R_1A_DOSE',
                        g_k_4_r_1b_dose_unit varchar2 path '$.G_K_4_R_1B_DOSE_UNIT',
                        g_k_4_r_4_start_datetime varchar2 path '$.G_K_4_R_4_START_DATETIME',
                        g_k_4_r_4_nf varchar2 path '$.G_K_4_R_4_NF',
                        g_k_4_r_5_stop_datetime varchar2 path '$.G_K_4_R_5_STOP_DATETIME',
                        g_k_4_r_5_nf varchar2 path '$.G_K_4_R_5_NF',
                        g_k_4_r_6a_duration_sec varchar2 path '$.G_K_4_R_6A_DURATION_SEC',
                        g_k_4_r_6b_unit varchar2 path '$.G_K_4_R_6B_DURATION_SEC',
                        g_k_4_r_7_lot_no varchar2 path '$.G_K_4_R_7_LOT_NO',
                        g_k_4_r_7_nf varchar2 path '$.G_K_4_R_7_NF',
                        g_k_4_r_8_dose_desc varchar2 path '$.G_K_4_R_8_DOSE_DESC',
                        g_k_4_r_9_1_formulation_id varchar2 path '$.G_K_4_R_9_1_FORMULATION_ID',
                        g_k_4_r_2 number path '$.G_K_4_R_2',
                        g_k_4_r_3 varchar2 path '$.G_K_4_R_3'
                    )
                )
        ) loop
            if case_rec.g_k_4_r_4_start_datetime is null then
                v_g_k_4_r_4 := case_rec.g_k_4_r_4_nf;
            elsif case_rec.g_k_4_r_4_start_datetime is not null then
                v_g_k_4_r_4 := to_char(to_date(substr(case_rec.g_k_4_r_4_start_datetime, 0, 10),
        'YYYY-MM-DD'),
                                       'YYYYMMDD');
            else
                v_g_k_4_r_4 := null;
            end if;

            if case_rec.g_k_4_r_7_lot_no is null then
                v_g_k_4_r_7 := case_rec.g_k_4_r_7_nf;
            elsif case_rec.g_k_4_r_7_lot_no is not null then
                v_g_k_4_r_7 := case_rec.g_k_4_r_7_lot_no;
            else
                v_g_k_4_r_7 := null;
            end if;

            if case_rec.g_k_4_r_5_stop_datetime is null then
                v_g_k_4_r_5 := case_rec.g_k_4_r_5_nf;
            elsif case_rec.g_k_4_r_5_stop_datetime is not null then
                v_g_k_4_r_5 := to_char(to_date(substr(case_rec.g_k_4_r_5_stop_datetime, 0, 10),
        'YYYY-MM-DD'),
                                       'YYYYMMDD');
            else
                v_g_k_4_r_5 := null;
            end if;

            select
                to_number(case_rec.g_k_4_r_6a_duration_sec)
            into v_g_k_4_r_6a
            from
                dual;

            if v_g_k_4_r_6a is null then
                v_g_k_4_r_6b := null;
            elsif v_g_k_4_r_6a >= 60 then
                v_g_k_4_r_6a := v_g_k_4_r_6a / 60;
                v_g_k_4_r_6b := 'min';
                if v_g_k_4_r_6a >= 60 then
                    v_g_k_4_r_6a := v_g_k_4_r_6a / 60;
                    v_g_k_4_r_6b := 'h';
                    if v_g_k_4_r_6a >= 24 then
                        v_g_k_4_r_6a := v_g_k_4_r_6a / 24;
                        v_g_k_4_r_6b := 'd';
                        if v_g_k_4_r_6a >= 7 then
                            v_g_k_4_r_6a := v_g_k_4_r_6a / 7;
                            v_g_k_4_r_6b := 'wk';
                        end if;

                    end if;

                end if;

            end if;

            insert into gom_e2br3_g_k_4_r (
                master_id,
                revision,
                product_id,
                g_k_4_r_10_1,
                g_k_4_r_11_1,
                g_k_4_r_1a,
                g_k_4_r_1b,
                g_k_4_r_4,
                g_k_4_r_5,
                g_k_4_r_6a,
                g_k_4_r_6b,
                g_k_4_r_7,
                g_k_4_r_8,
                g_k_4_r_9_1,
                g_k_4_r_2,
                g_k_4_r_3
            ) values ( new_record_id,
                       v_revision,
                       case_rec.seq_num,
                       case_rec.g_k_4_r_10_1_route,
                       gom_e2br3_argus_to_halo_code_decode('ROUTE', case_rec.g_k_4_r_11_1_pat_route),
                       case_rec.g_k_4_r_1a_dose,
                       gom_e2br3_argus_to_halo_code_decode('DOSE_UNITS', case_rec.g_k_4_r_1b_dose_unit),
                       v_g_k_4_r_4,
                       v_g_k_4_r_5,
                       v_g_k_4_r_6a,
                       v_g_k_4_r_6b,
                       v_g_k_4_r_7,
                       case_rec.g_k_4_r_8_dose_desc,
                       gom_e2br3_argus_to_halo_code_decode('FORMULATION', case_rec.g_k_4_r_9_1_formulation_id),
                       case_rec.g_k_4_r_2,
                       gom_e2br3_argus_to_halo_code_decode('INTERVAL_UNITS', case_rec.g_k_4_r_3) );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_g_k_4_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring)   ;              
    end;
---------------------------------------------------------------------------------------  
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.CAUSALITY_G_K_9_R[*]'
                    columns (
                        case_id varchar2 path '$.CASE_ID',
                        seq_num varchar2 path '$.SEQ_NUM',
                        event_seq varchar2 path '$.EVENT_SEQ',
                        prod_seq varchar2 path '$.PROD_SEQ',
                        g_k_9_i_1 varchar2 path '$.G_K_9_I_1',
                        g_k_9_i_3_1a varchar2 path '$.G_K_9_I_3_1A',
                        g_k_9_i_3_1b varchar2 path '$.G_K_9_I_3_1B',
                        g_k_9_i_3_2a varchar2 path '$.G_K_9_I_3_2A',
                        g_k_9_i_3_2b varchar2 path '$.G_K_9_I_3_2B',
                        g_k_9_i_4_dec varchar2 path '$.G_K_9_I_4_DEC_PRD',
                        g_k_9_i_4_rec varchar2 path '$.G_K_9_I_4_RECH_PRD',
                        g_k_9_i_2_r_3 varchar2 path '$.G_K_9_I_2_R_3',
                        g_k_9_i_2_r_1 varchar2 path '$.G_K_9_I_2_R_1',
                        g_k_9_i_2_r_2 varchar2 path '$.G_K_9_I_2_R_2',
                        listedness varchar2 path '$.LISTEDNESS'
                    )
                )
        ) loop
            if case_rec.g_k_9_i_3_1a is not null then
                v_g_k_9_i_3_1b := 's';
            else
                v_g_k_9_i_3_1b := null;
            end if;

            if case_rec.g_k_9_i_3_2a is not null then
                v_g_k_9_i_3_2b := 's';
            else
                v_g_k_9_i_3_2b := null;
            end if;

            if (
                case_rec.g_k_9_i_4_rec = '1'
                and case_rec.g_k_9_i_4_dec = '1'
            ) then
                v_g_k_9_i_4 := 1;
            elsif (
                case_rec.g_k_9_i_4_rec = '1'
                and case_rec.g_k_9_i_4_dec = '0'
            ) then
                v_g_k_9_i_4 := 2;
            elsif (
                case_rec.g_k_9_i_4_rec = '1'
                and case_rec.g_k_9_i_4_dec = '2'
            ) then
                v_g_k_9_i_4 := 3;
            elsif (
                case_rec.g_k_9_i_4_rec = '0'
                and case_rec.g_k_9_i_4_dec = '3'
            ) then
                v_g_k_9_i_4 := 4;
            else
                v_g_k_9_i_4 := null;
            end if;

            insert into gom_e2br3_g_k_9_i (
                master_id,
                revision,
                event_id,
                product_id,
                g_k_9_i_1,
                g_k_9_i_3_1a,
                g_k_9_i_3_1b,
                g_k_9_i_3_2a,
                g_k_9_i_3_2b,
                g_k_9_i_4,
                g_k_9_i_2_r_3,
                g_k_9_i_2_r_1,
                g_k_9_i_2_r_2,
                g_k_9_i_2_r_listedness,
                ae_dechallenge,
                ae_rechallenge
            ) values ( new_record_id,
                       v_revision,
                       case_rec.event_seq,
                       case_rec.prod_seq,
                       case_rec.g_k_9_i_1,
                       case_rec.g_k_9_i_3_1a,
                       v_g_k_9_i_3_1b,
                       case_rec.g_k_9_i_3_2a,
                       v_g_k_9_i_3_2b,
                       v_g_k_9_i_4,
                       gom_e2br3_argus_to_halo_code_decode('CAUSALITY_CATEGORY', case_rec.g_k_9_i_2_r_3),
                       gom_e2br3_argus_to_halo_code_decode('CAUSALITY_SOURCE', case_rec.g_k_9_i_2_r_1),
                       case_rec.g_k_9_i_2_r_2,
                       case_rec.listedness,
                       case_rec.g_k_9_i_4_dec,
                       case_rec.g_k_9_i_4_rec );

        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_g_k_9_i '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--  dbms_output.put_line(errorstring);  
    end;
/*******************************************************F Block************************************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.LAB1_F_R[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        seq_num number path '$.SEQ_NUM',
                        f_r_1_lab_test_date varchar2 path '$.F_R_1_LAB_TEST_DATE',
                        f_r_2_1_test_name varchar2 path '$.F_R_2_1_TEST_NAME',
                        f_r_2_2a_dict_id varchar2 path '$.F_R_2_2A_DICT_ID',
                        f_r_2_2b_llt_code varchar2 path '$.F_R_2_2B_LLT_CODE',
                        f_r_3_1_assessment varchar2 path '$.F_R_3_1_ASSESSMENT',
                        f_r_3_2_results varchar2 path '$.F_R_3_2_RESULTS',
                        f_r_3_3_unit varchar2 path '$.F_R_3_3_UNIT',
                        f_r_3_4_notes varchar2 path '$.F_R_3_4_NOTES',
                        f_r_4_norm_low varchar2 path '$.F_R_4_NORM_LOW',
                        f_r_5_norm_high varchar2 path '$.F_R_5_NORM_HIGH',
                        f_r_7_info_available varchar2 path '$.F_R_7_INFO_AVAILABLE'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_f_r (
                    master_id,
                    revision,
                    id,
                    f_r_1,
                    f_r_2_1,
                    f_r_2_2a,
                    f_r_2_2b,
                    f_r_3_1,
                    f_r_3_2,
                    f_r_3_3,
                    f_r_3_4,
                    f_r_4,
                    f_r_5,
                    f_r_7
                ) values ( new_record_id,
                           v_revision,
                           case_rec.seq_num,
                           to_char(to_date(substr(case_rec.f_r_1_lab_test_date, 0, 10),
                                   'YYYY-MM-DD'),
                                   'YYYYMMDD'),
                           case_rec.f_r_2_1_test_name,
                           case_rec.f_r_2_2a_dict_id,
                           to_number(case_rec.f_r_2_2b_llt_code),
                           to_number(gom_e2br3_argus_to_halo_code_decode('LAB_ASSESSMENT', case_rec.f_r_3_1_assessment)),
                           case_rec.f_r_3_2_results,
                           case_rec.f_r_3_3_unit,
                           case_rec.f_r_3_4_notes,
                           case_rec.f_r_4_norm_low,
                           case_rec.f_r_5_norm_high,
                           decode(
                               nvl(case_rec.f_r_7_info_available, 0),
                               0,
                               'false',
                               1,
                               'true'
                           ) );

            end if;
        end loop;
--F_R_6_COMMENTS  
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.LAB2_F_R[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        seq_num number path '$.SEQ_NUM',
                        f_r_6_comments varchar2 path '$.F_R_6_COMMENTS'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                update gom_e2br3_f_r
                set
                    f_r_6 = case_rec.f_r_6_comments
                where
                        id = case_rec.seq_num
                    and master_id = new_record_id;

            end if;
        end loop;

    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_f_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--dbms_output.put_line(errorstring);  
    end;
/*******************************************************H Block************************************************************************/
    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.NARRATIVES_H'
                    columns (
                        case_id number path '$.CASE_ID',
                        h_1_narrative varchar2 path '$.H_1_NARRATIVE',
                        h_2_comment_txt varchar2 path '$.H_2_COMMENT_TXT',
                        h_4_comment_txt varchar2 path '$.H_4_COMMENT_TXT'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_h (
                    master_id,
                    revision,
                    h_1,
                    h_2,
                    h_4
                ) values ( new_record_id,
                           v_revision,
                           case_rec.h_1_narrative,
                           case_rec.h_2_comment_txt,
                           case_rec.h_4_comment_txt );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_h '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
--dbms_output.put_line(errorstring);  
    end;

    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.NARRATIVES_H3[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        h_3_r_1a varchar2 path '$.H_3_R_1A',
                        h_3_r_1b varchar2 path '$.H_3_R_1B'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_h_3_r (
                    master_id,
                    revision,
                    h_3_r_1a,
                    h_3_r_1b
                ) values ( new_record_id,
                           v_revision,
                           case_rec.h_3_r_1a,
                           to_number(case_rec.h_3_r_1b) );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_h_3_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;

    begin
        for case_rec in (
            select
                *
            from
                json_table ( v_json_text, '$.NARRATIVES_H3[*]'
                    columns (
                        case_id number path '$.CASE_ID',
                        h_5_r_1a varchar2 path '$.H_5_R_1A',
                        h_5_r_1b varchar2 path '$.H_5_R_1B'
                    )
                )
        ) loop
            if case_rec.case_id is not null then
                insert into gom_e2br3_h_5_r (
                    master_id,
                    revision,
                    h_5_r_1a,
                    h_5_r_1b
                ) values ( new_record_id,
                           v_revision,
                           case_rec.h_5_r_1a,
                           case_rec.h_5_r_1b );

            end if;
        end loop;
    exception
        when others then
            errorstring := ' HALO R3 tables - gom_e2br3_h_5_r '
                           || substr(sqlerrm, 1, 1000);
            gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
    end;
-------------------------------------------------------------------------  
    commit;
-- END of all inserts  
-- End Of the procedure exception  
exception
    when others then
        errorstring := ' HALO R3 tables'
                       || substr(sqlerrm, 1, 1000);
        gom_e2br3_argus_icsr_transfer_log('Error while reading/inserting updated data into child table', errorstring);
end;
/

