create index halodb.idx_gom_meddra_query_clusters_mr on
    halodb.gom_meddra_query_clusters (
        master_id,
        revision,
        entity_id
    );


-- sqlcl_snapshot {"hash":"b67e3b998425cf8c5b17305471919b7072bbc807","type":"INDEX","name":"IDX_GOM_MEDDRA_QUERY_CLUSTERS_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_QUERY_CLUSTERS_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}