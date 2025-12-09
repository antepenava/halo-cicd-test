grant delete on halodb.vw_gom_process_master to halo;

grant insert on halodb.vw_gom_process_master to halo;

grant select on halodb.vw_gom_process_master to halo with grant option;

grant select on halodb.vw_gom_process_master to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_master to utplsql3;

grant update on halodb.vw_gom_process_master to halo;


-- sqlcl_snapshot {"hash":"0745754d63573f11d9bc00ea12efc028fc3b689e","type":"OBJECT_GRANT","name":"object_grants_as_grantor.HALODB.VIEW.VW_GOM_PROCESS_MASTER","schemaName":"HALODB","sxml":""}