-- liquibase formatted sql
-- changeset HALO:1764246180909 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\halo_ctx.sql
-- sqlcl_snapshot src/database/halo/package_bodies/halo_ctx.sql:null:22c09cecfd1c0b3c3ba0d3133abb7a6b8a977990:create

create or replace package body halo.halo_ctx is
/******************************************************************************
   NAME:       HALO_CTX
   PURPOSE:    Handles the multi-tenant context variable
               (Set the secret app variable to the current Tenant ID to limit access.)
   AUTHOR:     David Lomax
   REVISIONS:
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.2        2025/07/02  JD         3. HLP-13583: Add P101_LOGIN_ENTITY_ID parameter to HALO email link
   1.1        2024/08/21  lomaxd     2. HLP-6688: Added new internal Authentication for Mart/ETL.
   1.0        2024        jens?      1. Created this package body.
******************************************************************************/

    procedure set_context (
        p_name  in varchar2,
        p_value in varchar2
    ) is
    begin
        dbms_session.set_context('halo_ctx', p_name, p_value);
    end set_context;

    procedure set_halo_entity_id (
        p_value in varchar2
    ) is
    begin
        set_context('halo_entity_id', p_value);
    end set_halo_entity_id;

    procedure set_halo_user_ctx is
        v_user_entity_id number;
        v_count          number;
    begin
        execute immediate ( 'SELECT count(1) FROM GOM_MY_ENTITIES WHERE ENTITY_ID = :1' )
        into v_count
            using v('LOGIN_ENTITY_ID');
        if v_count > 0 then
            dbms_session.set_context('halo_ctx',
                                     'halo_entity_id',
                                     v('LOGIN_ENTITY_ID'));
        else
            execute immediate ( 'SELECT ENTITY_ID FROM GOM_USERS_ENTITY WHERE UPPER(USER_LOGIN_ID) = UPPER(:1) FETCH FIRST ROW ONLY' )
            into v_user_entity_id
                using v('APP_USER');
            dbms_session.set_context('halo_ctx', 'halo_entity_id', v_user_entity_id);
        end if;

    end set_halo_user_ctx;

   -- For OLTP only:
    function authenticate_internal (
        p_tenant_id in number,
        p_api_key   in varchar2
    ) return boolean is
    begin
        return halodb.prohalo_root.authenticate_internal(
            p_tenant_id => p_tenant_id,
            p_api_key   => p_api_key
        );
    end authenticate_internal;

end halo_ctx;
/

