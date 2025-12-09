-- liquibase formatted sql
-- changeset HALO:1764246100744 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_orgentity.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_orgentity.sql:null:206c269213dfd7f3ceb2d5e9e5c3362cd5114876:create

create or replace function halo.gom_user_orgentity (
    p_user_login_id varchar2
) return varchar2 is
   ------------------------------------------------
   -- Purpose:            This function retrieves org. entity of a user
   -- Input/Output:       p_user_loginid: ID of the user
   --                     returns: the org. entity ID of the user
   -- Version:            1.0
   -- Changes:            1.0, 2019-08-06 Created (PSP)
   ------------------------------------------------
    v_user_orgentity_id number;
begin
    begin
      --select USER_ORGENTITY into v_user_orgentity_id from gom_users where user_login_id = p_user_login_id;
        select
            user_orgentity_id
        into v_user_orgentity_id
        from
            gom_user_entities
        where
            user_id = (
                select
                    user_id
                from
                    gom_users
                where
                    user_login_id = p_user_login_id
            );

    exception
        when others then
            return null;
    end;

    return v_user_orgentity_id;
end;
/

