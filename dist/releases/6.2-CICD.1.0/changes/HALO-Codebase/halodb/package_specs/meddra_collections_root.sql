-- liquibase formatted sql
-- changeset HALODB:1764246824782 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\meddra_collections_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/meddra_collections_root.sql:null:42922693e62f7bbc427bb64edd552bf9b5106e65:create

create or replace package halodb.meddra_collections_root is
/******************************************************************************
   NAME:       MEDDRA_COLLECTIONS_ROOT
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2025/03/13  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'LABELLING';
    k_package_name constant varchar2(50 char) := 'MEDDRA_COLLECTIONS_ROOT';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
    k_email_recipient constant varchar2(50 char) := 'David.Lomax@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'db-support-group@insife.com';

   -- Scheduled job details
    k_job_name constant varchar2(128 char) := 'JOB_MEDDRA_COL_DD';
    k_job_str constant varchar2(2000 char) := 'MEDDRA_COLLECTIONS_ROOT.DO_ALL;';

   -- Other
    k_threads constant number := 12;
    k_pt_count_threshold constant number := 0.1;
    procedure process_clusters (
        p_thread_id in number
    );

    procedure kill_all;

    procedure do_all;

    procedure do_all_background;

end meddra_collections_root;
/

