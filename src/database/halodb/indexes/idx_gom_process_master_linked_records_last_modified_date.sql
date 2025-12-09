create index halodb.idx_gom_process_master_linked_records_last_modified_date on
    halodb.gom_process_master_linked_records (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"e24f81b5e6fc8f7241ed9a24b82ea69f836c213d","type":"INDEX","name":"IDX_GOM_PROCESS_MASTER_LINKED_RECORDS_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_MASTER_LINKED_RECORDS_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}