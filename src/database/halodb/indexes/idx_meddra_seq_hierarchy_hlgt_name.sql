create index halodb.idx_meddra_seq_hierarchy_hlgt_name on
    halodb.meddra_seq_hierarchy (
        hlgt_name
    );


-- sqlcl_snapshot {"hash":"d975c1594b7866e41053f5c7cb0445858e0e1fae","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_HLGT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_HLGT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}