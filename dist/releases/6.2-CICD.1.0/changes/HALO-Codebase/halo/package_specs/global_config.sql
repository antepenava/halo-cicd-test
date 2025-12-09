-- liquibase formatted sql
-- changeset HALO:1764246439031 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\global_config.sql
-- sqlcl_snapshot src/database/halo/package_specs/global_config.sql:null:ba68d32b63c29a79801f13657781b4558e090e2a:create

create or replace package halo.global_config is
/******************************************************************************
   NAME:       GLOBAL_CONFIG (ProHalo version)
   PURPOSE:    Global Configuration lookups
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.4        2025/07/17  lomaxd     20. Added GET_VALUE with Language.
   2.3        2025/01/24  lomaxd     19. Added GET_WHODD_SDG_WF_ID.
   2.2        2024/02/12  AJ         18. HLP-7772: Added function GET_ROOT_ORGANISATION.
   2.1        2024/03/05  lomaxd     17. Added GET_MEDDRA_SMQ_WF_ID.
   2.0        2024/02/16  lomaxd     16. Added GET_MEDDRA_CURRENT_LANGUAGE.
   1.9        2024/02/08  lomaxd     15. Updated GET_MEDDRA_COL_SERIOUS_MASTER_ID.
   1.8        2024/02/06  lomaxd     14. Moved config keys here from GLOBAL_ROOT_CONFIG.
   1.7        2024/02/05  lomaxd     13. Added overload of SET_VALUE with p_Entity_Specific parameter.
   1.6        2023/12/18  lomaxd     12. Removed SET_DEFAULTS_SIMPLEUSER.
   1.5        2023/11/17  lomaxd     11. Added SET_DEFAULTS_SIMPLEUSER + SET_DEFAULTS_SUPERUSER.
   1.45       2023/09/23  lomaxd     10. Added function GET_LOGGING_LEVEL, and added constant k_KEY_LOGGING_LEVEL.
   1.44       2023/08/23  lomaxd     9. Added SET_VALUE overload without Description.
   1.43       2023/07/23  lomaxd     8. Added REGISTER_AUTOMATORS.
   1.42       2023/04/17  lomaxd     7. Added GET_ENVIRONMENT_NAME, GET_ENVIRONMENT_TIER, SET_ENVIRONMENT_NAME, SET_ENVIRONMENT_TIER, EMAIL_PARAMETERS and Parameter/Key constants.
   1.41       2023/02/23  lomaxd     6. Added SET_DEFAULTS_DKMA
   1.4        2023/02/20  lomaxd     5. Added MedDRA collection getters
   1.3        2023/02/08  lomaxd     4. Added wrappers to return result as a Boolean (for flags in config), and Number.
   1.2        2023/01/05  lomaxd     3. Added overload of SET_KEY with Visible flag, to expose SMTP settings to the Mart.
   1.1        2022/10/06  lomaxd     2. Added version for Key only
   1.0        2022/08/16  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'GLOBAL_CONFIG';

   -- Other constants
    k_lv_refid_config_switches constant number := 45;

   -- Parameters
    k_parameter_core_config constant varchar2(50 char) := 'Core config';

   -- Keys
    k_key_logging_level constant varchar2(50 char) := 'Log Level';
    k_key_environment_name constant varchar2(50 char) := 'Environment Name';
    k_key_environment_tier constant varchar2(50 char) := 'Environment Tier';
    k_key_api_auth_disabled constant varchar2(4000 char) := 'API_AUTHENTICATION_DISABLED';
    function get_value (
        p_parameter     in varchar2,
        p_key           in varchar2,
        p_language_code in varchar2
    ) return varchar2;

    function get_value (
        p_parameter in varchar2,
        p_key       in varchar2
    ) return varchar2;

    function get_value (
        p_key in varchar2
    ) return varchar2;

    function get_value_boolean (
        p_parameter in varchar2,
        p_key       in varchar2
    ) return boolean;

    function get_value_boolean (
        p_key in varchar2
    ) return boolean;

    function get_value_number (
        p_parameter in varchar2,
        p_key       in varchar2
    ) return number;

    function get_value_number (
        p_key in varchar2
    ) return number;

    function get_meddra_col_serious_master_id return number;

    function get_meddra_col_alert_master_id return number;

    function get_meddra_current_version return number;

    function get_meddra_current_language return varchar2;

    function get_meddra_coding_fuzzy_enabled return boolean;

    function get_meddra_coding_fuzzy_threshold return number;

    function get_meddra_smq_wf_id return number;

    function get_whodd_sdg_wf_id return number;

    function get_logging_level return number;

    function get_environment_name return varchar2;

    function get_environment_tier return varchar2;

    function get_root_organisation return number;   -- HLP-7772
    procedure email_parameters (
        p_recipient in varchar2
    );

    procedure email_parameters;

    procedure register_automators;

    procedure set_environment_name (
        p_name in varchar2
    );

    procedure set_environment_tier (
        p_tier in varchar2
    );

    procedure set_value (
        p_parameter       in varchar2,
        p_key             in varchar2,
        p_value           in varchar2,
        p_description     in varchar2,
        p_visible         in number,
        p_entity_specific in number
    );

    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number
    );

    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2
    );

    procedure set_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_value     in varchar2
    );

    procedure set_defaults (
        p_tier in varchar2
    );

    procedure set_defaults_mhra (
        p_tier in varchar2
    );

    procedure set_defaults_dkma (
        p_tier in varchar2
    );

    procedure set_defaults_superuser (
        p_tier in varchar2
    );

    procedure recompile_me;

end global_config;
/

