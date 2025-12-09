create index halodb.idx_gpm_linked_records_lmid on
    halodb.gom_process_master_linked_records (
        linked_master_id
    );


-- sqlcl_snapshot {"hash":"69fcd2b1bf863b2d30fac245c535ca527872f6ec","type":"INDEX","name":"IDX_GPM_LINKED_RECORDS_LMID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_LINKED_RECORDS_LMID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}