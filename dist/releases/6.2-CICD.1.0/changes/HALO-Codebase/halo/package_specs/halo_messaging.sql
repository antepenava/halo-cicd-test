-- liquibase formatted sql
-- changeset HALO:1764246441559 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\halo_messaging.sql
-- sqlcl_snapshot src/database/halo/package_specs/halo_messaging.sql:null:6b5d38a778c51a7123058dd5a04a39e465ec542a:create

create or replace package halo.halo_messaging as
   /******************************************************************************
      NAME:       HALO_MESSAGING
      PURPOSE:    xxx in JSON format
      AUTHOR:     David Lomax
      
      Ver        Date        Author     Description
      ---------  ----------  ---------  ------------------------------------
      1.1        2024-01-17  lomaxd     2. Added overload of GET_TEMPLATE_ACK, for addition of p_Supplement_JSON.
      1.0        2023-12-22  lomaxd     1. Created this package.
   ******************************************************************************/

   -- Logging
    k_module_name constant varchar2(50 char) := 'API';
    k_user_name constant varchar2(50 char) := 'HALO';
    k_package_name constant varchar2(50 char) := 'HALO_MESSAGING';

   -- Other
    k_debug_return_real_errors constant boolean := true;
    k_friendly_success_message constant varchar2(4000 char) := 'The API processed your request successfully.  There is no further acknowledgement/response to return.'
    ;
    k_friendly_error_message constant varchar2(4000 char) := 'An unexpected error has occurred which the API was unable to handle.  There is no acknowledgement/response to return.  Please report this to support@insife.com with details of your message.  We are sorry for any inconvenience caused.'
    ;

   -- *************************************************** HELPER FUNCTIONS ***************************************************

    function authenticate_tenant (
        p_tenant_id          in number,
        p_auth_hash          in varchar2,
        p_auth_timestamp_str in varchar2
    ) return number;

    function get_template_ack (
        p_status          in varchar2,
        p_code            in number,
        p_message         in varchar2,
        p_supplement_json in clob
    ) return clob;

    function get_template_ack (
        p_status  in varchar2,
        p_code    in number,
        p_message in varchar2
    ) return clob;

end;
/

