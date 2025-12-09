create index halodb.gom_process_master_linked_records_linkedfk on
    halodb.gom_process_master_linked_records (
        linked_master_id,
        linked_revision
    );


-- sqlcl_snapshot {"hash":"0789d88bf33511efb02ee632e02d9ff13834cbca","type":"INDEX","name":"GOM_PROCESS_MASTER_LINKED_RECORDS_LINKEDFK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS_LINKEDFK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}