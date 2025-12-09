create index halodb.idx_meddra_seq_hierarchy_hlt_name_u on
    halodb.meddra_seq_hierarchy ( upper(hlt_name) );


-- sqlcl_snapshot {"hash":"f768d7f3a94f2a2e4c5aaa14af6250276d98f369","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_HLT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_HLT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"HLT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}