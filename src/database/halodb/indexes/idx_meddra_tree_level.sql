create index halodb.idx_meddra_tree_level on
    halodb.meddra_tree (
        meddra_level
    );


-- sqlcl_snapshot {"hash":"672b58bee414b1730b5c4e3449bd9d4599b214a8","type":"INDEX","name":"IDX_MEDDRA_TREE_LEVEL","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_TREE_LEVEL</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_TREE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEDDRA_LEVEL</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}