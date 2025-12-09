create index halodb.idx_gom_audit_char_update_time on
    halodb.gom_audit_chars (
        update_time
    );


-- sqlcl_snapshot {"hash":"64ff012ee19b0996167fafe12c421903f58a3a26","type":"INDEX","name":"IDX_GOM_AUDIT_CHAR_UPDATE_TIME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CHAR_UPDATE_TIME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CHARS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPDATE_TIME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}