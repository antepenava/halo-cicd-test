create index halodb.idx_gom_whodd_cluster_pairs_mr on
    halodb.gom_whodd_cluster_pairs (
        master_id,
        revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"762e7680efbc1f139bbebe5ae4cbd48fcbf56333","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_PAIRS_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_PAIRS_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_PAIRS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}