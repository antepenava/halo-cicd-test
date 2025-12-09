create unique index halodb.idx_gom_process_child_temp_audit_pk on
    halodb.gom_process_child_temp_audit (
        audit_seq,
        old_new
    );


-- sqlcl_snapshot {"hash":"58039f42e9b0c36bf8cd1226cc99ae5abd404679","type":"INDEX","name":"IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CHILD_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>AUDIT_SEQ</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>OLD_NEW</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}