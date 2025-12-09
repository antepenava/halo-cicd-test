create index halodb.idx_gom_audit_chars_master_id on
    halodb.gom_audit_chars (
        process_record_id
    );


-- sqlcl_snapshot {"hash":"38a64b7a60b101a762c7ce05b177bbc1efab1bff","type":"INDEX","name":"IDX_GOM_AUDIT_CHARS_MASTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CHARS_MASTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CHARS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PROCESS_RECORD_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}