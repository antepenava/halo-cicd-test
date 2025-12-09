-- liquibase formatted sql
-- changeset HALODB:1764246824700 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\master_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/master_bulk.sql:null:259088dd2c20c13d1bdd90b3a80eccb87027f352:create

create or replace package halodb.master_bulk is

/******************************************************************************
   NAME:       MASTER_BULK
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024-02-18  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'MASTER_BULK';

   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_MASTER_BULK';
    k_job_name_special constant varchar2(128 char) := 'JOB_MASTER_BULK_SPECIAL';
    k_job_str constant varchar2(2000 char) := 'MASTER_BULK.DO_ALL;';
    k_job_str_special constant varchar2(2000 char) := 'MASTER_BULK.DO_ALL_SPECIAL;';
    procedure recompile_me;

    procedure do_noidx_gpm;

    procedure do_idx_gpm;

    procedure do_all_indexes;

    procedure clean_revisions;

    procedure repair_dup_gpm;

   -- Do all
    procedure do_all;

    procedure do_all_special;

    procedure do_all_background;

    procedure do_all_special_background;

    procedure start_scheduled_job;

    procedure stop_scheduled_job;

end master_bulk;
/

