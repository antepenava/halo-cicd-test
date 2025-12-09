create index halodb.idx_meddra_seq_hierarchy_hlgt_name_u on
    halodb.meddra_seq_hierarchy ( upper(hlgt_name) );


-- sqlcl_snapshot {"hash":"e4179f61d207f1ddb25c14618f5d9edde67a6713","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_HLGT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_HLGT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"HLGT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}