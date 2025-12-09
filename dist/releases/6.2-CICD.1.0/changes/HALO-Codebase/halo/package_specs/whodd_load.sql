-- liquibase formatted sql
-- changeset HALO:1764246451471 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\whodd_load.sql
-- sqlcl_snapshot src/database/halo/package_specs/whodd_load.sql:null:4e080dc0f7093af62e5e1d76f34d41dd63c8b61e:create

create or replace package halo.whodd_load is

/******************************************************************************
   NAME:       WHODD_LOAD
   PURPOSE:    Import WHO Drug Dictionary from load tables
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.1        2025/09/23  lomaxd     13. Moved Scenario enabled constants to Scenario disabled flags in config.
   2.01       2025/09/18  lomaxd     12. Fix metadata Page ID datatype.
   2.0        2025/09/08  lomaxd     11. Added GET_COLLECTION_VERSION_ID.
   1.9        2025/07/30  lomaxd     10. HLP-14592: Added overload for FLATTEN_SDG_COLLECTIONS to process specific versions.
   1.8        2025/07/17  lomaxd     9. Added Get Latest/Current Version functions.
   1.7        2025/07/01  lomaxd     8. Added Version converter functions.
   1.6        2025/06/18  lomaxd     7. Added GET_DEFAULT_VERSION for common population of default WHODD Version.
   1.5        2025/06/18  lomaxd     6. Added INIT_GPC for common population of GOM_PROCESS_CHILD initial attributes.
   1.4        2025/06/10  lomaxd     5. HLP-13414: Moved GET_SHORT_VERSION_NUM from WHODD_LOAD_ROOT to here.
   1.3        2025/05/22  lomaxd     4. HLP-12931: Handle WHODD Versions.
   1.2        2025/03/21  lomaxd     3. HLP-12848: Clone Collection for new Master ID too.
   1.1        2025/03/04  lomaxd     2. HLP-12392: Clone Collection for new Revision.
   1.0        2025/01/28  lomaxd     1. HLP-12377: Create Halo collections from WHODD SDGs.
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'WHODD_LOAD';

   -- Sources
   --k_SRC_SLC_WHO                  CONSTANT VARCHAR2(60 CHAR) := 'WHODD';
   --k_SRC_SLC_WHO_KR_LINK          CONSTANT VARCHAR2(60 CHAR) := 'WHODD KOREA-LINK';
    k_gpm_source_system_ref_prefix_sdg constant varchar2(60 char) := 'SDG-';
    k_concat_name_suffix_sdg constant varchar2(60 char) := ' SDG';
    k_col_type_lv_ref_id constant number := 116931;
    k_col_category_lv_ref_id constant number := 115434;

   -- Preferences
   --k_Truncate_WHODD_Load_Tables   CONSTANT BOOLEAN := FALSE;
   --k_Truncate_WHODD_Tables        CONSTANT BOOLEAN := TRUE;
   --k_ORG_X_ORG_PERMS_TO_SELF      CONSTANT BOOLEAN := TRUE;
   --k_ORG_X_ORG_PERMS_TO_ROOT      CONSTANT BOOLEAN := FALSE;
    k_default_owner_id constant number := 1;
    k_default_language constant varchar2(5 char) := 'EN';
    k_created_by constant varchar2(5 char) := 'WHODD';

   -- Other
    k_cp_dictionaries_id constant number := master.k_cp_dictionaries_id;
    k_wf_whodd_cdg_id constant number := master.k_wf_whodd_cdg_id;
    k_wf_whodd_sdg_id constant number := master.k_wf_whodd_sdg_id;
    k_metadata_page_id constant varchar2(10 char) := '299';

   -- System config keys
    k_config_parameter_whodd constant varchar2(2000 char) := 'WHODD';                                      -- The Parameter used for the system configuration relating to WHODD 
    k_config_key_whodd_org constant varchar2(60 char) := 'WHODDORG';

--   -- Scenarios switches
--   k_SCENARIO_01_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC directly added in my TC has it's name changed
--   --k_SCENARIO_02_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC Code directly added in my TC was removed
--   k_SCENARIO_03_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC Code (or descendent of one) in my TC was removed
--   k_SCENARIO_04_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG disassociated
--   k_SCENARIO_05_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG modified
--   k_SCENARIO_06_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A child ATC Code was inserted under an ATC Code (or descendent of one) in my TC
--   k_SCENARIO_07_DISABLED          CONSTANT BOOLEAN := FALSE;   -- An ATC Code (or descendent of one), had Drugs via ATC ThG associated
--   k_SCENARIO_08_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC has a member Drug Name changed
--   k_SCENARIO_09_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC has lost a MED_PROD_ID member
--   k_SCENARIO_10_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced; Drug Code is different
--   k_SCENARIO_11_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC (or member TCs) has been removed
--   k_SCENARIO_12_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC (or member TCs) has been remapped [and the new Drug Code is the same]
--   k_SCENARIO_13_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Collection in my TC (or member TCs) has been renamed
--   --k_SCENARIO_14_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Collection in my TC (or member TCs) contains a Drug Name which has been renamed
--   k_SCENARIO_15_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Collection in my TC (or member TCs) has been removed
--   k_SCENARIO_16_DISABLED          CONSTANT BOOLEAN := FALSE;    -- A Collection in my TC (or member TCs) have had member drugs removed
--   k_SCENARIO_17_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Collection in my TC (or member TCs) have had member drugs added
--   k_SCENARIO_18_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Collection in my TC (or member TCs) has been added (new member collection)
--   k_SCENARIO_19_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC has gained a MED_PROD_ID member
--   k_SCENARIO_20_DISABLED          CONSTANT BOOLEAN := FALSE;   -- A Drug Code in my TC (or member TCs) has it's MED_PROD_ID replaced. Drug Code is the same

   -- Scenarios switches config keys   
    k_scenario_01_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_01_DISABLED';
    k_scenario_02_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_02_DISABLED';
    k_scenario_03_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_03_DISABLED';
    k_scenario_04_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_04_DISABLED';
    k_scenario_05_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_05_DISABLED';
    k_scenario_06_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_06_DISABLED';
    k_scenario_07_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_07_DISABLED';
    k_scenario_08_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_08_DISABLED';
    k_scenario_09_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_09_DISABLED';
    k_scenario_10_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_10_DISABLED';
    k_scenario_11_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_11_DISABLED';
    k_scenario_12_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_12_DISABLED';
    k_scenario_13_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_13_DISABLED';
    k_scenario_14_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_14_DISABLED';
    k_scenario_15_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_15_DISABLED';
    k_scenario_16_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_16_DISABLED';
    k_scenario_17_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_17_DISABLED';
    k_scenario_18_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_18_DISABLED';
    k_scenario_19_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_19_DISABLED';
    k_scenario_20_disabled_key constant varchar2(100 char) := 'WHODD_IAR_SCENARIO_20_DISABLED';

   -- Public Helper functions
    procedure recompile_me;

    function get_latest_whodd_b_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_latest_whodd_b_link_kr_version return varchar2;

    function get_latest_whodd_c_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_latest_whodd_c_link_kr_version return varchar2;

    function get_latest_whodd_crt_jp_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_latest_whodd_sdg_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_latest_whodd_sdg_version_id (
        p_lang_code in varchar2
    ) return number;

    function get_current_whodd_b_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_current_whodd_b_link_kr_version return varchar2;

    function get_current_whodd_c_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_current_whodd_c_link_kr_version return varchar2;

    function get_current_whodd_crt_jp_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_current_whodd_sdg_version (
        p_lang_code in varchar2
    ) return varchar2;

    function get_collection_version_id (
        p_master_id in number,
        p_revision  in number
    ) return number;

    function get_short_version_num (
        p_short_name in varchar2
    ) return number;

   -- Version ID converters
    function get_version_id (
        p_short_name    in varchar2,
        p_language_code in varchar2
    ) return number;

    function convert_b3_ver_id_to_sdg_ver_id (
        p_version_id in number
    ) return number;

    function convert_sdg_ver_id_to_b3_ver_id (
        p_version_id in number
    ) return number;

    function convert_c3_ver_id_to_sdg_ver_id (
        p_version_id in number
    ) return number;

    function convert_sdg_ver_id_to_c3_ver_id (
        p_version_id in number
    ) return number;

    function convert_b3_ver_id_to_linkkorea_ver_id (
        p_version_id in number
    ) return number;

    function convert_linkkorea_ver_id_to_b3_ver_id (
        p_version_id in number,
        p_lang_code  in varchar2
    ) return number;

    function convert_c3_ver_id_to_linkkorea_ver_id (
        p_version_id in number
    ) return number;

    function convert_linkkorea_ver_id_to_c3_ver_id (
        p_version_id in number,
        p_lang_code  in varchar2
    ) return number;

    function convert_b3_ver_id_to_crt_jp_ver_id (
        p_version_id in number
    ) return number;

    function convert_crt_jp_ver_id_to_b3_ver_id (
        p_version_id in number
    ) return number;

    function convert_c3_ver_id_to_crt_jp_ver_id (
        p_version_id in number
    ) return number;

    function convert_crt_jp_ver_id_to_c3_ver_id (
        p_version_id in number
    ) return number;

   -- Used by WHO Drug Collection Builder
    procedure create_sdg_collection (
        p_sdg_group_id          in number,
        p_upversion_if_complete in number,   /* set to 1 to up-revision the target records (IF existing record workflow is complete) */
        p_include_sdg_content   in number,   /* set to 0 to load the SDG list without any content */
        p_whodd_sdg_version_str in varchar2,
        p_language_code         in varchar2
    );

    procedure create_sdg_collections (
        p_whodd_sdg_version_id in number
    );

    procedure create_sdg_collections;

    procedure flatten_collection (
        p_master_id in number,
        p_revision  in number
    );

    procedure flatten_sdg_collections (
        p_whodd_sdg_version_id in number
    );

    procedure flatten_sdg_collections;

    procedure flatten_cdg_collections;

    procedure flatten_all_collections;

    procedure clone_collection_content (
        p_old_master_id in number,
        p_new_master_id in number,
        p_old_revision  in number,
        p_new_revision  in number
    );

    function get_default_version (
        p_master_id in number,
        p_revision  in number,
        p_lang_code in varchar2
    ) return varchar2;
   --FUNCTION LOOKUP_TYPE (p_ID IN NUMBER, p_WF_is_complete IN NUMBER) RETURN VARCHAR2;
    procedure init_gpc (
        p_master_id in number,
        p_revision  in number
    );

   -- For building Concatenated Name for Novartis!
    function get_col_category (
        p_cat_num in number
    ) return varchar2;

    function get_col_type (
        p_type_num in number
    ) return varchar2;

    function get_col_type (
        p_type_num       in number,
        p_wf_is_complete in number
    ) return varchar2;

    function get_concatenated_name (
        p_master_id in number,
        p_revision  in number
    ) return varchar2;

   -- Back end data fixing only
    procedure fix_gpc_dups;

    procedure fix_gpc_sdg_data;

   -- Change Detection / "Impact Analysis Report"
    procedure do_collection_cd (
        p_master_id      in number,
        p_revision       in number,
        p_new_version_pk in number
    );

    procedure do_collection_cd (
        p_master_id     in number,
        p_short_version in varchar2,
        p_language_code in varchar2
    );

    procedure do_collection_cd (
        p_master_id     in number,
        p_short_version in varchar2
    );

    procedure do_collections_cd (
        p_old_version_pk in number,
        p_new_version_pk in number
    );

end whodd_load;
/

