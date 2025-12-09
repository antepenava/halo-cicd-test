create or replace function halo.get_azure_tok return varchar2 is 
------------------------------------------------ 
-- Purpose:            Get Azure access token
-- Input/Output:        
-- Version:            1.0, 12-sep-2020
-- Changes:            1.0, Created (PSP) 
--                     2.0, Update to refresh the azure token when called (PSP)
--                     3.0, PSP, 22-08-2021, Updated to align with GOM_AZURE_LOGIN and added System as default user (required for backend processes) JIRA HAL-72
------------------------------------------------ 

    v_tok varchar2(4000);
begin
    select
        tok
    into v_tok
    from
        gom_user_tok
    where
        upper(user_login_id) = nvl(
            upper(v('APP_USER')),
            'SYSTEM'
        );

    return v_tok;
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GET_AZURE_TOK', 4,
                                 'ERROR: GET_AZURE_TOK: Unexpected error ' || sqlerrm);

        return null;
end;
/


-- sqlcl_snapshot {"hash":"9d4ee3ae109aa45a5a2b43376dc87f6b6279c940","type":"FUNCTION","name":"GET_AZURE_TOK","schemaName":"HALO","sxml":""}