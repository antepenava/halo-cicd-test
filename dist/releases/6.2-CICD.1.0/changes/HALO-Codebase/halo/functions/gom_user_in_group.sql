-- liquibase formatted sql
-- changeset HALO:1764246100300 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_user_in_group.sql
-- sqlcl_snapshot src/database/halo/functions/gom_user_in_group.sql:null:afba08fd03c262cde76751eb323c817b1583f0ae:create

create or replace function halo.gom_user_in_group (
    p_user_id in varchar2,
    p_group   in varchar2
) return number is
/******************************************************************************
   NAME:       GOM_USER_IN_GROUP
   PURPOSE:    Check if a user is in a group / has a role.
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024-10-21  lomaxd     1. Created this package, like, did this really not exist!?
******************************************************************************/

    v_userid varchar2(2000 char) := upper(trim(p_user_id));
    v_group  varchar2(2000 char) := upper(trim(p_group));
    v_result number;
begin
    select
        case
            when count(1) = 0 then
                0
            else
                1
        end is_admin
    into v_result
    from
             gom_usergroups ug
        join gom_users_in_groups uig on ug.usergroup_id = uig.users_in_groups_usergroup_id
    where
            upper(ug.usergroup_name) = v_group
        and uig.users_in_groups_user_id = v_userid
        and ug.nullified_date is null;

    return v_result;
exception
    when others then
        halo_db_logger.write_log(null,
                                 v('APP_USER'),
                                 null,
                                 'GOM_USER_IN_GROUP',
                                 4,
                                 'Unhandled exception: '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace());

        return 0;
end;
/

