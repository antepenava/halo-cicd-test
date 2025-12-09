create index halodb.gom_master_child_list_entity_id on
    halodb.gom_process_child_list (
        entity_id
    );


-- sqlcl_snapshot {"hash":"326ec83eabb0013c19ff90dc4f31ed6c495bfac4","type":"INDEX","name":"GOM_MASTER_CHILD_LIST_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_MASTER_CHILD_LIST_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CHILD_LIST</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}