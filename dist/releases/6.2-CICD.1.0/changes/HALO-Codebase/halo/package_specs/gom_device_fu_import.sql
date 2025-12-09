-- liquibase formatted sql
-- changeset HALO:1764246439464 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_device_fu_import.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_device_fu_import.sql:null:0ea8740f3f9de89cbc268d68ce82d5b891e6b726:create

create or replace package halo.gom_device_fu_import as
/******************************************************************************
   NAME:       GOM_DEVICE_FU_IMPORT
   PURPOSE:    Dynamically generates SQL to populate the follow-up tables for DEVICE case follow-up import handling 
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2022-02-22    Peter Stroyer Pallesen  Created
   2.0        2024-12-04    Lada Skoflic            Added arguments p_init_revision and p_fu_revision in all procedures calls (CUST-1134)
******************************************************************************/

    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'DEVICE';
    k_package_name constant varchar2(50 char) := 'GOM_DEVICE_FU_IMPORT';
    function get_decoded_col_sql (
        p_filter      varchar2,
        p_column_name varchar2
    ) return varchar2;

    function remove_special_chars (
        p_input varchar2
    ) return varchar2;

    procedure get_section_mir_admin_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_device_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_device_class_mdr_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_device_class_ivdr_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_incident_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_dev_distrib_country_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_dev_nb_id_num_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_patient_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_patient_info_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_clinical_event_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_sql (
        p_tablename      varchar2,
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number,
        p_excludecolumns varchar2 default null
    );

    procedure get_section_sql_clobs (
        p_tablename      varchar2,
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number,
        p_includecolumn  varchar2 default null
    );

    procedure get_section_mir_clinical_event_info_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_mfr_investigation_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_mfr_inv_code_choice_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_similar_incidents_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_similar_incidents_period_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_initial_reporter_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_contact_info_reporter_info_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_reporter_details_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_reporter_details_contact_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_device_info_distrib_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_device_info_gmdn_cts_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_eudamed_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_eudamed_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_mfr_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_mfr_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_nca_ref_multi_dev_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_pmcfpmpf_id_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_nca_ref_fsca_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

    procedure get_section_mir_psr_id_sql (
        p_init_master_id in number,
        p_init_revision  in number default null,
        p_fu_master_id   in number,
        p_fu_revision    in number default null,
        p_collection_id  in number
    );

end;
/

