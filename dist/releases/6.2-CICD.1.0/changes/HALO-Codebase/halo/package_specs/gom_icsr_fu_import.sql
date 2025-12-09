-- liquibase formatted sql
-- changeset HALO:1764246439681 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_icsr_fu_import.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_icsr_fu_import.sql:null:49ab8b16597fb894138da9934109707b34646569:create

create or replace package halo.gom_icsr_fu_import as
/******************************************************************************
   NAME:       GOM_ICSR_FU_IMPORT
   PURPOSE:    Dynamically generates SQL to populate the follow-up tables for ICSR case follow-up import handling 
   REVISIONS:
   Ver        Date          Author                  Description
   ---------  ----------    -----------             ------------------------------------
   1.0        2021-10-16    Peter Stroyer Pallesen  Created
******************************************************************************/
    function get_decoded_col_sql (
        p_filter      varchar2,
        p_column_name varchar2
    ) return varchar2;

    procedure get_section_c_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_h_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_c_5_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_c_1_10_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_c_1_9_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_c_2_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_7_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_8_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_f_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_9_2_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_9_4_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_10_7_1_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_d_10_8_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_e_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_g_k_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_g_k_9_i_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_g_k_7_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_g_k_2_3_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

    procedure get_section_g_k_4_r_sql (
        p_init_master_id in number,
        p_fu_master_id   in number,
        p_collection_id  in number
    );

end;
/

