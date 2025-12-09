create table halodb.gom_device_case_cleanup_list (
    master_id                       number,
    revision                        number,
    entity_id                       number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_device_case_cleanup_list_id number default ( halo.seq_gom_device_case_cleanup_list_pk.nextval ) not null enable
)
    parallel;

alter table halodb.gom_device_case_cleanup_list
    add constraint gom_device_case_cleanup_list_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_device_case_cleanup_list
    add constraint gom_device_case_cleanup_list_revision_nn check ( revision is not null ) enable;


-- sqlcl_snapshot {"hash":"43270dc0d6c94307c07c4b48e93ac311dd5af239","type":"TABLE","name":"GOM_DEVICE_CASE_CLEANUP_LIST","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_DEVICE_CASE_CLEANUP_LIST</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_DEVICE_CASE_CLEANUP_LIST_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>(HALO.SEQ_GOM_DEVICE_CASE_CLEANUP_LIST_PK.nextVal)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <CHECK_CONSTRAINT_LIST>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_DEVICE_CASE_CLEANUP_LIST_REVISION_NN</NAME>\n            <CONDITION>REVISION IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_DEVICE_CASE_CLEANUP_LIST_MASTER_ID_NN</NAME>\n            <CONDITION>MASTER_ID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n      </CHECK_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n      <TABLE_PROPERTIES>\n         <PARALLEL>AUTOMATIC</PARALLEL>\n      </TABLE_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}