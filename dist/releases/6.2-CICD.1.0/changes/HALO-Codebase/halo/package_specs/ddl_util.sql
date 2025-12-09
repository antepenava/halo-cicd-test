-- liquibase formatted sql
-- changeset HALO:1764246438448 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\ddl_util.sql
-- sqlcl_snapshot src/database/halo/package_specs/ddl_util.sql:null:6f46c6661192e1af17c3132b1bdde669c76d41fa:create

create or replace package halo.ddl_util as
/******************************************************************************
   NAME:       DDL_UTIL
   PURPOSE:    Helps track tables, sequences, constraints, indexes.

   REVISIONS:
   Ver   Date        Author   Description
   ----  ----------  -------  ------------------------------------
   1.3   2023/10/03  lomaxd   ProHalo version.
   1.2   2023/08/11  lomaxd   Added MOVE_INDEXES_SCHEMA, FIXUP_LAST_MODIFIED_DATE.
   1.1   2023/05/30  lomaxd   Added DO_REPORT, MOVE_INDEX_SCHEMA, COMPILE_INVALID_OBJECTS, ENABLE_ALL_CONSTRAINTS, ENABLE_ALL_TRIGGERS, FIXUP
   1.0   2023/03/25  lomaxd   Created this package.
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'DDL_UTIL';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';   -- Do not use alarms@insife.com 
    k_email_sender_alarm constant varchar2(50 char) := 'alarms@insife.com';   -- For security alerts only
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';
    procedure move_index_schema (
        p_index_name in varchar2,
        p_old_owner  in varchar2,
        p_new_owner  in varchar2
    );

    procedure move_indexes_schema (
        p_old_owner in varchar2,
        p_new_owner in varchar2
    );

    procedure compile_invalid_objects;

    procedure enable_all_constraints;

    procedure enable_all_triggers;

    procedure fixup_last_modified_date;

    procedure fixup;

    procedure capture;

    procedure do_report;

    procedure copy_indexes (
        p_index_from_schema in varchar2,
        p_table_from_schema in varchar2,
        p_index_to_schema   in varchar2,
        p_table_to_schema   in varchar2,
        p_table_pattern     in varchar2
    );

end ddl_util;
/

