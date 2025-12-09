create index halodb.idx_gom_meddra_clusters_cluster_threshold_low on
    halodb.gom_meddra_clusters (
        cluster_threshold_low
    );


-- sqlcl_snapshot {"hash":"8f2136962cab1970414272b395197f283ae92156","type":"INDEX","name":"IDX_GOM_MEDDRA_CLUSTERS_CLUSTER_THRESHOLD_LOW","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_CLUSTERS_CLUSTER_THRESHOLD_LOW</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CLUSTER_THRESHOLD_LOW</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}