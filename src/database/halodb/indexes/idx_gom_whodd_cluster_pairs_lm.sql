create index halodb.idx_gom_whodd_cluster_pairs_lm on
    halodb.gom_whodd_cluster_pairs (
        linked_master_id,
        linked_revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2e1a2b3f5a609c25ddffedea94165fc924f0f6d8","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_PAIRS_LM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_PAIRS_LM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_PAIRS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}