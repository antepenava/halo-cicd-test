create unique index halodb.idx_gom_audit_chars_pk on
    halodb.gom_audit_chars (
        gom_audit_chars_id
    );


-- sqlcl_snapshot {"hash":"3fbfa781b8584eb0aad9c3284c15ab0439347f84","type":"INDEX","name":"IDX_GOM_AUDIT_CHARS_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CHARS_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CHARS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_AUDIT_CHARS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}