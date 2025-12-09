create index halodb.idx_meddra_seq_hierarchy_meddra_version on
    halodb.meddra_seq_hierarchy (
        meddra_version
    );


-- sqlcl_snapshot {"hash":"0de7d584244d1731ea6c70be211798e400c2205d","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_MEDDRA_VERSION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_MEDDRA_VERSION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_VERSION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}