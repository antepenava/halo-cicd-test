-- liquibase formatted sql
-- changeset HALO:1764324117639 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_e2br3_argus_to_halo_code_decode.sql
-- sqlcl_snapshot src/database/halo/functions/gom_e2br3_argus_to_halo_code_decode.sql:null:e2253eb04c7110b00ff416ee9a41169539ae6a9a:create

create or replace function halo.gom_e2br3_argus_to_halo_code_decode (
    v_argus_code_list_id varchar2,
    v_argus_code         varchar2
) return varchar2 as
    v_argus_code_return varchar2(50);
    v_errorstring       varchar2(2000);
    v_code              varchar2(100);  
  
/**********************************************************************************  
-- File Name   :        H02_GOM_E2BR3_ARGUS_TO_HALO_CODE_DECODE.sql  
-- Purpose:             To convert Argus code values to HALO code values  
-- Input/Output:        v_argus_code_list_id   ARGGUS_CODE_LIST_ID from argus_code_list_mapping  
                        v_argus_code           ARGUS-CODE from argus_code_list_mapping  
						Returns ARGUS_DISPLAY_VALUE (R3 accesptable values) from argus_code_list_mapping where argus_code matches with v_argus_code  
-- Version:             1.0, 26-May-2020 by Kranthi Kishore Gandla  
--                      2.0, 29-05-2021, PSP, Updated to use "en" code for causality values (these are free-text fields in HALO)
 
**********************************************************************************/
begin  
  
  
-- argus_decode_context = 'ISOA2'  
    if v_argus_code_list_id in ( 'COUNTRY' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'ISOA2';  
  
  
---- argus_decode_context = 'E2B_R3'          
    elsif v_argus_code_list_id in ( 'EVENT_OUTCOME', 'DEV_PHASE', 'REPORTING_DESTINATION_TYPE', 'LICENSE_CATEGORY', 'ATTACHMENT_CLASSIFICATION'
    ,
                                    'ACTION_TAKEN', 'AGE_GROUPS', 'LAB_ASSESSMENT', 'RISK_CATEGORY_OTC', 'REPORTING_CATEGORY',
                                    'ROUTE_ACQUIRE_OTC', 'TERMHIGHLIGHTED' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'E2B_R3';   
          
          
---- argus_decode_context = 'UCUM_CODE'          
    elsif v_argus_code_list_id in ( 'DOSE_UNITS', 'INTERVAL_UNITS', 'LAB_TEST_UNITS', 'GESTATION_PERIOD', 'STRENGTH_UNITS',
                                    'AGE_UNITS' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'UCUM_CODE';   
          
---- argus_decode_context = 'E2B'          
    elsif v_argus_code_list_id in ( 'CASE_CLASSIFICATION', 'ROUTE', 'REPORT_TYPE', 'GENDER', 'REPORTER_TYPE' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'E2B';   
          
---- argus_decode_context = 'NULL_FLAVOR'          
    elsif v_argus_code_list_id in ( 'NULL_FLAVOR' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'NULL_FLAVOR';   
          
  
  
  
---- argus_decode_context = 'en'          
    elsif v_argus_code_list_id in ( 'FORMULATION' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'en';   
          
  
	---- argus_decode_context = 'CUST_HALO_WF_CODE'          
    elsif v_argus_code_list_id in ( 'ARGUS_WORKFLOW_STATE' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'CUST_HALO_WF_CODE';   
         
  	---- argus_decode_context = 'EU_CODE'          
    elsif v_argus_code_list_id in ( 'CAUSALITY_SOURCE', 'CAUSALITY_CATEGORY' ) then
        select
            argus_display_value
        into v_argus_code_return
        from
            argus_code_list_mapping
        where
                argus_code = v_argus_code
            and argus_code_list_id = v_argus_code_list_id
            and argus_decode_context = 'en';

    end if;

    return v_argus_code_return;
exception
    when others then
        return null;
end;
/

