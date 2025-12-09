create index halodb.idx_gom_process_child_temp_audit_child_id on
    halodb.gom_process_child_temp_audit (
        child_id
    );


-- sqlcl_snapshot {"hash":"28f453efaf88856c3998f98ecb4de87d5194318f","type":"INDEX","name":"IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_CHILD_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_PROCESS_CHILD_TEMP_AUDIT_CHILD_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_PROCESS_CHILD_TEMP_AUDIT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CHILD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}