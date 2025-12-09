create index halodb.idx_meddra_tree_fk_parent on
    halodb.meddra_tree (
        fk_parent
    );


-- sqlcl_snapshot {"hash":"45960740e252c3c05750db9cee6cc2265d728790","type":"INDEX","name":"IDX_MEDDRA_TREE_FK_PARENT","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_TREE_FK_PARENT</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_TREE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>FK_PARENT</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}