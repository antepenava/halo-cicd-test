-- liquibase formatted sql
-- changeset HALO:1764246560645 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\routing_wait.sql
-- sqlcl_snapshot src/database/halo/procedures/routing_wait.sql:null:184875e9b07063f363d1d9808213fb0fdd74f73f:create

create or replace procedure halo.routing_wait (
    p_wf_task_instance_id in number
) as
begin
    commit;
    dbms_lock.sleep(60); -- Sleep for 60 seconds
end;
/

