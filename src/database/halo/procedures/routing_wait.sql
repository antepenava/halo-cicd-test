create or replace procedure halo.routing_wait (
    p_wf_task_instance_id in number
) as
begin
    commit;
    dbms_lock.sleep(60); -- Sleep for 60 seconds
end;
/


-- sqlcl_snapshot {"hash":"184875e9b07063f363d1d9808213fb0fdd74f73f","type":"PROCEDURE","name":"ROUTING_WAIT","schemaName":"HALO","sxml":""}