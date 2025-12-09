grant delete on halodb.vw_gom_process_child to halo;

grant insert on halodb.vw_gom_process_child to halo;

grant select on halodb.vw_gom_process_child to halo with grant option;

grant select on halodb.vw_gom_process_child to interface_datamart with grant option;

-- grant select on halodb.vw_gom_process_child to utplsql3;

grant update on halodb.vw_gom_process_child to halo;


-- sqlcl_snapshot {"hash":"0b564cf54ab538181aa8763b1959a87440078ca9","type":"OBJECT_GRANT","name":"object_grants_as_grantor.HALODB.VIEW.VW_GOM_PROCESS_CHILD","schemaName":"HALODB","sxml":""}