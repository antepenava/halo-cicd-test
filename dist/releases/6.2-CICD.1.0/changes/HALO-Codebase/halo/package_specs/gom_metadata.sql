-- liquibase formatted sql
-- changeset HALO:1764324897305 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_metadata.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_metadata.sql:null:5ecaf861eb4e3249de87e975e3aa6d65179e9997:create

create or replace package halo.gom_metadata as
/******************************************************************************
   NAME:       GOM_METADATA
   PURPOSE:    Imports metadata values (accept / reject) via page 671
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   3.0        2025-01-27    Amit Kumar              HLP-11483: Added GOM_E2BR3_G_K_DEVICE table and added hardcoded MIR data-element
   2.0        2024-07-22    Peter Stroyer Pallesen  Added gom_process_master    - HLP-9822  
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
******************************************************************************/

    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'GOM_METADATA';
    -- Core
    l_master_table varchar2(100) := 'GOM_PROCESS_MASTER';    
    
    -- Product
    l_product_table varchar2(100) := 'GOM_E2BR3_G_K';    
    
    -- Patient
    l_patient_table varchar2(100) := 'GOM_E2BR3_D';    

    -- C-section
    l_case_table varchar2(100) := 'GOM_E2BR3_C';
    l_c_1_10_r_table varchar2(100) := 'GOM_E2BR3_C_1_10_R';
    l_c_1_9_1_r_table varchar2(100) := 'GOM_E2BR3_C_1_9_1_R';
    l_c_2_r_table varchar2(100) := 'GOM_E2BR3_C_2_R';
    l_c_4_r_table varchar2(100) := 'GOM_E2BR3_C_4_R';
    l_c_5_1_r_table varchar2(100) := 'GOM_E2BR3_C_5_1_R';
    l_d_10_7_1_r_table varchar2(100) := 'GOM_E2BR3_D_10_7_1_R';
    l_d_10_8_r_table varchar2(100) := 'GOM_E2BR3_D_10_8_R';
    l_d_7_1_r_table varchar2(100) := 'GOM_E2BR3_D_7_1_R';
    l_d_8_r_table varchar2(100) := 'GOM_E2BR3_D_8_R';
    l_d_9_2_r_table varchar2(100) := 'GOM_E2BR3_D_9_2_R';
    l_d_9_4_r_table varchar2(100) := 'GOM_E2BR3_D_9_4_R';
    l_gom_e2br3_f_r_table varchar2(100) := 'GOM_E2BR3_F_R';
    l_gom_e2br3_g_k_7_r_table varchar2(100) := 'GOM_E2BR3_G_K_7_R';

    -- GOM_E2BR3_G_K_9_I
    l_gom_ee2br3_g_k_9_i_2_r_table varchar2(100) := 'GOM_E2BR3_G_K_9_I';
    
    -- Substance 
    l_product_substance_table varchar2(100) := 'GOM_E2BR3_G_K_2_3_R';    
    
    -- Event
    l_event_table varchar2(100) := 'GOM_E2BR3_E';    
    
    -- Past EVENT history
    l_past_event_table varchar2(100) := 'GOM_E2BR3_D_7_1_R';    
    
    -- Past DRUG history
    l_past_drug_table varchar2(100) := 'GOM_E2BR3_D_8_R';
    
    -- Dosage
    l_product_dosage_table varchar2(100) := 'GOM_E2BR3_G_K_4_R';

    -- Product Device
    l_product_device_table varchar2(100) := 'GOM_E2BR3_G_K_DEVICE';

    -- Narrative
    l_narrative_table varchar2(100) := 'GOM_E2BR3_H';

    -- device table related data-element name
    l_imdrf_annex_table varchar2(100) := 'GOM_E2BR3_E_X_REFERENCES';
    l_imdrf_code_choice_value varchar2(100) := 'INCIDENT_EVENT_X_REF_VALUE';
    procedure post_process_elements (
        p_wf_task_instance_id number default null,
        p_master_id           number default null,
        p_master_revision     number default null
    );

    procedure accept_element (
        p_id                         number,
        p_parent_id                  number default null, -- LEGACY
        p_halo_parent_pk_id          number,
        p_halo_pk_id                 number,
        p_dataelement_name           varchar2,
        p_master_id                  number,
        p_master_revision            number,
        p_seq1                       number, -- Generic Item ID
        p_seq2                       number, -- Generic Item parent ID
        p_app_user                   varchar2,
        p_dataelement_value          clob,
        p_dataelement_value_override clob,
        p_seq3                       number default null
    );

    procedure reject_element (
        p_id         number,
        p_app_user   varchar2,
        p_halo_pk_id number
    );

    function format_values (
        p_input clob
    ) return clob;

end;
/

