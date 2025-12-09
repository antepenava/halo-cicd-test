create table halodb.gom_lit_search_results (
    id        number default halo.gom_lit_search_results_seq.nextval,
    created   timestamp(6) default current_timestamp,
    updated   timestamp(6),
    master_id number,
    entity_id number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    status    varchar2(200 byte),
    payload   clob not null enable
)
    parallel;

create unique index halodb.gom_lit_search_results_pk on
    halodb.gom_lit_search_results (
        id
    );

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_id_nn check ( id is not null ) enable;

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_lit_search_results
    add constraint gom_lit_search_results_pk
        primary key ( id )
            using index halodb.gom_lit_search_results_pk enable;


-- sqlcl_snapshot {"hash":"20005d8797a46949f9c4acb6813e799092b60a18","type":"TABLE","name":"GOM_LIT_SEARCH_RESULTS","schemaName":"HALODB","sxml":"\n  <TABLE xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_LIT_SEARCH_RESULTS</NAME>\n   <RELATIONAL_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>HALO.GOM_LIT_SEARCH_RESULTS_SEQ.nextVal</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>CREATED</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n            <DEFAULT>CURRENT_TIMESTAMP</DEFAULT>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>UPDATED</NAME>\n            <DATATYPE>TIMESTAMP</DATATYPE>\n            <SCALE>6</SCALE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n            <DATATYPE>NUMBER</DATATYPE>\n            <DEFAULT>nvl(sys_context('halo_ctx','HALO_ENTITY_ID'),0)</DEFAULT>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>STATUS</NAME>\n            <DATATYPE>VARCHAR2</DATATYPE>\n            <LENGTH>200</LENGTH>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>PAYLOAD</NAME>\n            <DATATYPE>CLOB</DATATYPE>\n            <COLLATE_NAME>USING_NLS_COMP</COLLATE_NAME>\n            <NOT_NULL></NOT_NULL>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n      <CHECK_CONSTRAINT_LIST>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_LIT_SEARCH_RESULTS_ID_NN</NAME>\n            <CONDITION>ID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n         <CHECK_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_LIT_SEARCH_RESULTS_MASTER_ID_NN</NAME>\n            <CONDITION>MASTER_ID IS NOT NULL</CONDITION>\n         </CHECK_CONSTRAINT_LIST_ITEM>\n      </CHECK_CONSTRAINT_LIST>\n      <PRIMARY_KEY_CONSTRAINT_LIST>\n         <PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n            <NAME>GOM_LIT_SEARCH_RESULTS_PK</NAME>\n            <COL_LIST>\n               <COL_LIST_ITEM>\n                  <NAME>ID</NAME>\n               </COL_LIST_ITEM>\n            </COL_LIST>\n            <USING_INDEX></USING_INDEX>\n         </PRIMARY_KEY_CONSTRAINT_LIST_ITEM>\n      </PRIMARY_KEY_CONSTRAINT_LIST>\n      <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n      <PHYSICAL_PROPERTIES>\n         <HEAP_TABLE></HEAP_TABLE>\n      </PHYSICAL_PROPERTIES>\n      <TABLE_PROPERTIES>\n         <PARALLEL>AUTOMATIC</PARALLEL>\n      </TABLE_PROPERTIES>\n   </RELATIONAL_TABLE>\n</TABLE>"}