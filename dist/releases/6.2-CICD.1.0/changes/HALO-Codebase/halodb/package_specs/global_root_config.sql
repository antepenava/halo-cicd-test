-- liquibase formatted sql
-- changeset HALODB:1764246822536 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\global_root_config.sql
-- sqlcl_snapshot src/database/halodb/package_specs/global_root_config.sql:null:0401f91b456d58d30502ded4c593fa46500cc96d:create

create or replace package halodb.global_root_config is
/******************************************************************************
   NAME:       GLOBAL_ROOT_CONFIG (ProHalo version)
   PURPOSE:    Global Configuration lookups
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   2.5        2024/02/06  lomaxd     21. Added DISABLE_AUTHENTICATION + ENABLE_AUTHENTICATION.
   2.4        2024/02/06  lomaxd     20. Moved config keys from here to GLOBAL_CONFIG.
   2.3        2024/02/05  lomaxd     19. Added overload of SET_VALUE with p_Entity_Specific parameter.
   2.2        2023/12/19  lomaxd     18. Added DO_IDX_ALL.
   2.1        2023/12/18  lomaxd     17. Added SET_DEFAULTS_GLOBAL.
   2.0        2023/11/21  lomaxd     16. Added MAKE_LIST_ENTITY_SPECIFIC to COPY_GOM_LV_TO_ALL_TENANTS, otherwise there are apparent duplicates (ENTITY_ID=1 + x)
   1.9        2023/11/16  lomaxd     15. Added COPY_GOM_LV_TO_ALL_TENANTS. 
   1.8        2023/11/16  lomaxd     14. Removed per-tenant calls which are delegated to HALO.GLOBAL_CONFIG.
   1.71       2023/11/07  lomaxd     13. Added constant k_LV_REFID_Automation_functions.
   1.7        2023/10/25  lomaxd     12. Added COPY_GOM_LV.
   1.6        2023/09/26  lomaxd     11. New package instance as GLOBAL_ROOT_CONFIG, operating on ENTITY_ID=1 only for ProHalo.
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
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'CORE';
    k_package_name constant varchar2(50 char) := 'GLOBAL_ROOT_CONFIG';

   -- Other constants
    k_root_entity_id constant number := 1;
    k_lv_refid_automation_functions constant number := 22;
    k_lv_refid_config_switches constant number := 45;

   -- Parameters
    k_parameter_core_config constant varchar2(50 char) := 'Core config';
    procedure do_idx_all;

    function get_value (
        p_parameter     in varchar2,
        p_key           in varchar2,
        p_language_code in varchar2,
        p_entity_id     in number
    ) return varchar2;

    function get_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return varchar2;

    function get_value (
        p_key       in varchar2,
        p_entity_id in number
    ) return varchar2;

    function get_value_boolean (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return boolean;

    function get_value_boolean (
        p_key       in varchar2,
        p_entity_id in number
    ) return boolean;

    function get_value_number (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_entity_id in number
    ) return number;

    function get_value_number (
        p_key       in varchar2,
        p_entity_id in number
    ) return number;

    function get_logging_level return number;

    function get_environment_name return varchar2;

    function get_environment_tier return varchar2;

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
        p_entity_id       in number,
        p_entity_specific in number
    );

    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_visible     in number,
        p_entity_id   in number
    );

    procedure set_value (
        p_parameter   in varchar2,
        p_key         in varchar2,
        p_value       in varchar2,
        p_description in varchar2,
        p_entity_id   in number
    );

    procedure set_value (
        p_parameter in varchar2,
        p_key       in varchar2,
        p_value     in varchar2,
        p_entity_id in number
    );

    procedure make_list_entity_specific (
        p_ref_id in number
    );

    procedure copy_gom_lv (
        p_ref_id         in number,
        p_from_entity_id in number,
        p_to_entity_id   in number
    );

    procedure copy_gom_lv_to_all_tenants (
        p_ref_id         in number,
        p_from_entity_id in number
    );

    procedure disable_api_authentication;

    procedure enable_api_authentication;

    procedure set_defaults (
        p_tier      in varchar2,
        p_entity_id in number
    );

    procedure set_defaults_mhra (
        p_tier      in varchar2,
        p_entity_id in number
    );

    procedure set_defaults_dkma (
        p_tier      in varchar2,
        p_entity_id in number
    );

    procedure set_defaults_global (
        p_tier in varchar2
    );

    procedure recompile_me;

    function export_lv_as_sql (
        p_lv_ref_id in number
    ) return clob;

end global_root_config;
/

