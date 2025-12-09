create or replace procedure halo.gom_add_study_to_org (
    p_study_id number,
    user_name  varchar2
) is 
------------------------------------------------ 
-- Purpose:            Adds a Study to the organizational entity of a specific user 
-- Input/Output:       p_study_id: Study to be added 
--                     user_name: Name of the user - the organizational entity of the user is appended with the specified study  
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    user_org     varchar2(255);
    user_has_org number;
begin
    select
        count(*)
    into user_has_org
    from
        gom_users
    where
        user_login_id = user_name;

    if user_has_org = 1 then 
    -- Add study to users org. entity 
        select
            user_orgentity
        into user_org
        from
            gom_users
        where
            user_login_id = user_name;

        gom_orgentity_x_study_add(
            p_study_id     => p_study_id,
            p_orgentity_id => user_org
        );
    end if;

end;
/


-- sqlcl_snapshot {"hash":"4d4b58cc15096b86cc013460217640471bb45e1e","type":"PROCEDURE","name":"GOM_ADD_STUDY_TO_ORG","schemaName":"HALO","sxml":""}