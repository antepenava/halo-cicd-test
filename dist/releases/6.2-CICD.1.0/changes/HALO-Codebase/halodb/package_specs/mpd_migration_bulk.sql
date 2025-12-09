-- liquibase formatted sql
-- changeset HALODB:1764325191611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\mpd_migration_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_specs/mpd_migration_bulk.sql:null:b851b45ade3abd2ff29309f8ce3da531ae748f6a:create

create or replace package halodb.mpd_migration_bulk is
/******************************************************************************
   NAME:       MPD_MIGRATION_BULK
   PURPOSE:    Helps clean up partially migrated date
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.8        2023/10/27  lomaxd     10. ProHalo: Moved to HALODB.
   1.71       2023/09/27  lomaxd     9. Updated for ProHalo.
   1.7        2023/06/06  lomaxd     8. Added MIGRATE_MP_LICS + MIGRATE_MP_GROUPS + MIGRATE_MP_LIC_LINK + MIGRATE_MP_GROUP_LINK.
   1.6        2023/05/10  lomaxd     7. Moved Indexes from here to PRODUCT_MANAGEMENT package.
   1.5        2023/05/05  lomaxd     6. Removed constants (reference MASTER package instead).
   1.4        2023/04/28  lomaxd     5. Added COUNT_ALL_RECS.
   1.3        2023/04/05  lomaxd     4. Added DO_ALL_INDEXES for MPD Index creation.
   1.2        2023/04/03  lomaxd     3. Added parameterized DO_ALL.
   1.1        2023/03/31  lomaxd     2. Migrated product migration code in here from script!
   1.0        2023/03/28  lomaxd     1. Created to reliably delete entities from MPD
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'GUI';
    k_package_name constant varchar2(50 char) := 'MPD_MIGRATION_BULK';
                                    
   -- Scheduled job details          
    k_job_name constant varchar2(50 char) := 'JOB_MPD_MIGRATION';
    k_job_str constant varchar2(2000 char) := 'MPD_MIGRATION_BULK.DO_ALL;';

   -- Align, analyze, clean
    procedure count_all_recs;

    procedure align_seqs;

    procedure analyze_mpd_tbls;

    procedure delete_all;

    procedure delete_mps;

   -- Migrate
    procedure migrate_substances (
        p_source_slc in varchar2
    );

    procedure migrate_pharm_forms (
        p_source_slc in varchar2
    );

    procedure migrate_mps (
        p_source_slc in varchar2
    );

    procedure migrate_mp_lics (
        p_source_slc in varchar2
    );

    procedure migrate_mp_groups (
        p_source_slc in varchar2
    );

    procedure migrate_mp_lic_link (
        p_source_slc in varchar2
    );

    procedure migrate_mp_group_link (
        p_source_slc in varchar2
    );

   -- Wrappers
    procedure do_all (
        p_source_slc  in varchar2,
        p_source_name in varchar2
    );

    procedure do_all;

    procedure do_all_background;

end mpd_migration_bulk;
/

