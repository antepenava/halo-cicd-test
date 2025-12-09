create unique index halodb.idx_gom_audit_clob_pk on
    halodb.gom_audit_clob (
        gom_audit_clob_id
    );


-- sqlcl_snapshot {"hash":"5a38a809f4c0510bb2989405d071321c5a7bbefb","type":"INDEX","name":"IDX_GOM_AUDIT_CLOB_PK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AUDIT_CLOB_PK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AUDIT_CLOB</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_AUDIT_CLOB_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}