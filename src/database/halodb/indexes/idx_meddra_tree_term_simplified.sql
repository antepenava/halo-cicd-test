create index halodb.idx_meddra_tree_term_simplified on
    halodb.meddra_tree (
        term_simplified
    );


-- sqlcl_snapshot {"hash":"21e490999847ed19add51f776340ff81fab1ea4f","type":"INDEX","name":"IDX_MEDDRA_TREE_TERM_SIMPLIFIED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_TREE_TERM_SIMPLIFIED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_TREE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TERM_SIMPLIFIED</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}