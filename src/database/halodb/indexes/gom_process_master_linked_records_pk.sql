create unique index halodb.gom_process_master_linked_records_pk on
    halodb.gom_process_master_linked_records (
        id
    );


-- sqlcl_snapshot {"hash":"e9e977a726dd94d3a0cdf04d53be786da67b5656","type":"INDEX","name":"GOM_PROCESS_MASTER_LINKED_RECORDS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}