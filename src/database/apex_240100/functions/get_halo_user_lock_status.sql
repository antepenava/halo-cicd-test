create or replace function apex_240100.get_halo_user_lock_status (
    p_username varchar2
) return varchar2 as
    v_locked varchar2(10);
begin
    if apex_util.get_account_locked_status(p_username) then
        v_locked := 'Locked';
    else
        v_locked := 'Not locked';
    end if;

    return v_locked;
end;
/


-- sqlcl_snapshot {"hash":"2f1a8d9ac97c3084063d2f65abc85cdd611379ef","type":"FUNCTION","name":"GET_HALO_USER_LOCK_STATUS","schemaName":"APEX_240100","sxml":""}