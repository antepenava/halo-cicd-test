create index halodb.idx_gpm_linked_revision on
    halodb.gom_process_master_linked_records (
        linked_revision
    );


-- sqlcl_snapshot {"hash":"ca263d857b4ec97f17c6cac4be56ac04c119c3de","type":"INDEX","name":"IDX_GPM_LINKED_REVISION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GPM_LINKED_REVISION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_MASTER_LINKED_RECORDS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}