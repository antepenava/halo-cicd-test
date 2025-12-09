-- liquibase formatted sql
-- changeset HALODB:1764246821984 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\data_cleaning_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/data_cleaning_bulk.sql:null:5c1beaec517b3bcab4ebe48bc3c6f2bb7d023b6e:create

create or replace package halodb.data_cleaning_bulk is
/******************************************************************************
   NAME:       DATA_CLEANING
   PURPOSE:    Clean data in HALO
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.3        2023/08/09  lomaxd     4. Added data cleaning of UoM in GOM_LV (LV_REFID=513), and linked values in MPD_MP_PP_ING for *_UNIT_ID.
   1.2        2023/06/01  lomaxd     3. Added separate DO_MEDICINES + DO_DEVICES procs.
   1.1        2023/05/20  lomaxd     2. Added RESTORE_DEVICE_MASTER_RECORDS to fix lost data.  Added clean GPM.
   1.0        2022/10/20  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'Data Cleaning';
    k_package_name constant varchar2(50 char) := 'DATA_CLEANING';

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_DATA_CLEANING';
    k_job_str constant varchar2(2000 char) := 'DATA_CLEANING.DO_ALL;';
    k_default_owner_org_id constant number := 1;
    procedure recompile_me;

    procedure fix_mpd_mp_pp_ing_uom_refs;

    procedure mpd_data_fixes;

    procedure mpd_device_data_fixes;

    procedure clean_mir_reporter_details;

    procedure clean_mir_contact_info_reporter;

    procedure clean_gpm;

    procedure restore_device_master_records;

    procedure do_medicines;

    procedure do_devices;

    procedure do_all;

    procedure do_all_background;

end data_cleaning_bulk;
/

