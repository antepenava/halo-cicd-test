create index halodb.idx_gom_audit_chars_id2 on
    halodb.gom_audit_chars (
        process_record_id,
        record_version
    );


-- sqlcl_snapshot {"hash":"eacebb60c6fc948b99e0a9da37415c8634f654ab","type":"INDEX","name":"IDX_GOM_AUDIT_CHARS_ID2","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CHARS_ID2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CHARS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PROCESS_RECORD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>RECORD_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}