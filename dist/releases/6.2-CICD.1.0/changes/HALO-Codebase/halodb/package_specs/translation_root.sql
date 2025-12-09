-- liquibase formatted sql
-- changeset HALODB:1764246826165 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\translation_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/translation_root.sql:null:644d7f37bbbfaa0e3955f1b0a130d25d4a004ad5:create

create or replace package halodb.translation_root is
/******************************************************************************
   NAME:       TRANSLATION_ROOT
   PURPOSE:    Wrapper for caching translations.
               Back end version which generates translations from WHODD + MedDRA.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.1        2025/08/13  lomaxd     2. Made DO_IDX public.
   1.0        2024/10/25  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'TRANSLATION_ROOT';

   -- Scheduled job details              
    k_job_name constant varchar2(128 char) := 'JOB_TRANSLATION_LOAD';
    k_job_str constant varchar2(2000 char) := 'TRANSLATION_ROOT.DO_ALL;';

   -- Other
    k_default_lang constant varchar2(50 char) := 'EN';
    k_test_encoding constant varchar2(50 char) := 'Japanese Kana: ｼﾞﾝｴｷｹﾝｻﾖｳｼﾔｸ, Kanji: 腎液検査用試薬';

   -- Job
    procedure recompile_me;

    procedure load_from_staging;

    procedure do_idx;

    procedure do_all;

    procedure do_all_background;

    procedure start_scheduled_job;

    procedure stop_scheduled_job;

end translation_root;
/

