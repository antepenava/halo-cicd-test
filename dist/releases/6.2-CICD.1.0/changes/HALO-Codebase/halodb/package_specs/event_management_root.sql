-- liquibase formatted sql
-- changeset HALODB:1764246822384 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\event_management_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/event_management_root.sql:null:30644cf06ea04e0d32958d9c2d6fd3d495e14f43:create

create or replace package halodb.event_management_root is
/******************************************************************************
   NAME:       EVENT_MANAGEMENT_ROOT
   PURPOSE:    Scheduled/queued events
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/02/26  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'GUI';
    k_package_name constant varchar2(50 char) := 'EVENT_MANAGEMENT_ROOT';

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_MPD_EVENT_QUEUE';
    k_job_str constant varchar2(2000 char) := 'EVENT_MANAGEMENT_ROOT.PROCESS_QUEUE;';

   -- Util
    procedure recompile_me;

   -- Queuing (Manual operations)
    procedure create_job;

    procedure start_job;

    procedure stop_job;

    procedure disable_job;

    procedure disable_and_stop_job;

    procedure enable_job;

    procedure clear_queue;

    procedure reprocess_failed;

    procedure force_reset;

    procedure process_queue;

end event_management_root;
/

