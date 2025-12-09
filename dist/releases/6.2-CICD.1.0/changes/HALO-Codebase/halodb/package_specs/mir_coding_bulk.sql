-- liquibase formatted sql
-- changeset HALODB:1764325191564 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\mir_coding_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/mir_coding_bulk.sql:null:f50a1894a14da054a6a7f8526124a0969b5b375d:create

create or replace package halodb.mir_coding_bulk is
/******************************************************************************
   NAME:       MIR_CODING_BULK
   PURPOSE:    Code incoming MIR Devices
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.6        2024/07/22  lomaxd     13. Added REMOVE_DERIVED_OR_CODES_FROM_MIRS.
   1.5        2023/11/10  lomaxd     12. Moved SET_DEFAULTS config delegation to single version (HALO.MIR_CODING PKG).
   1.4        2023/09/26  lomaxd     11. ProHalo version - refactored.
   1.34       2023/08/22  lomaxd     10. Added SET_CODING_PREFERENCE overload without Description.  Renamed SET_CONFIG_DEFAULTS to SET_DEFAULTS.  Added SET_DEFAULTS_DKMA + SET_DEFAULTS_MHRA.
   1.33       2023/08/13  lomaxd     9. Added missing REMOVE_INVALID_OR_CODES_FROM_MIRS to clean invalid coding after PI rebuild.
   1.32       2023/08/09  lomaxd     8. Moved SET_DEFAULT_CONFIG, GET_CODING_PREFERENCE, SET_CODING_PREFERENCE,
                                        and all Config switch constants from MIR_CODING, to here, where they are managed centrally.
   1.31       2023/04/20  lomaxd     7. Added missing constant for Suggestions.
   1.3        2023/04/17  lomaxd     6. Added DO_TOP_SUGGESTIONS.
   1.22       2023/04/17  lomaxd     5. Added DO_ALL_INDEXES.
   1.21       2023/03/29  lomaxd     4. Added UNCODE_DEVICES procedure
   1.2        2022/07/28  lomaxd     3. Moved MIGRATE_BHSE to MIR_MIGRATION package.
   1.1        2022/07/04  lomaxd     2. Added MIGRATE_BHSE for MHRA.
   1.0        2022/01/21  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'GUI';
    k_package_name constant varchar2(50 char) := 'MIR_CODING_BULK';

   -- Email
    k_email_sender constant varchar2(50 char) := 'support@insife.com';
   --k_EMAIL_RECIPIENT              CONSTANT VARCHAR2 (50 CHAR) := 'David.Lomax@insife.com';
    k_email_recipient constant varchar2(50 char) := 'db-support-group@insife.com';

   -- MIR Origins
    k_origin_device_info constant varchar2(50 char) := 'MIR_DEVICE_INFO';

   -- Substance Name types
    k_snt_preferred constant number := 1;
    k_snt_alias constant number := 2;
    k_snt_translation constant number := 3;
    k_snt_misspelling constant number := 4;
   
   -- Other
    k_intensive_mon_flag_true constant number := 1;
    k_auth_proc_cap constant number := 1;
    k_auto_suggestion_threshold constant number := 0.8;
    k_top_suggestions_timebox_hrs constant number := 10 / 60;   -- 10 mins whilst in testing period
    k_hashing_timebox_hrs constant number := 10 / 60;   -- 10 mins whilst in testing period
    k_regex_halo_code constant varchar2(50 char) := '([A-Z][A-Z][A-Z])[0-9]+';
    k_regex_derived_halo_code constant varchar2(50 char) := '(PIX)[0-9]+';
   
   -- Preferences
    k_lock_once_coded constant boolean := true;

   -- Scheduled job details
    k_job_name constant varchar2(50 char) := 'JOB_MIR_CODING';
    k_job_str constant varchar2(2000 char) := 'MIR_CODING_BULK.DO_ALL;';
   
   -- HELPERS
    procedure clean_reported_orgs;

    procedure uncode_devices;

   -- BULK
    procedure remove_invalid_or_codes_from_mirs;

    procedure remove_derived_or_codes_from_mirs;

    procedure do_all_indexes;

    procedure generate_dev_map;

    procedure apply_dev_map;

    procedure code_map_reported_device;

   -- Common Invocations
    procedure do_top_suggestions;

    procedure do_all;

    procedure do_all_background;

    procedure recompile_me;

end mir_coding_bulk;
/

