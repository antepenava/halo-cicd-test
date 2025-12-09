create index halodb.idx_meddra_tree_serious_flag on
    halodb.meddra_tree (
        serious_flag
    );


-- sqlcl_snapshot {"hash":"11e2dfb7c85ac06d572c39890c957137c3cd671b","type":"INDEX","name":"IDX_MEDDRA_TREE_SERIOUS_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_TREE_SERIOUS_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_TREE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SERIOUS_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}