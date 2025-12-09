create index halodb.idx_gom_meddra_query_clusters_dl_mr on
    halodb.gom_meddra_query_clusters_dl (
        master_id,
        linked_master_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"adb4e6eafce46f33bfb6797b7011af48c575a073","type":"INDEX","name":"IDX_GOM_MEDDRA_QUERY_CLUSTERS_DL_MR","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_QUERY_CLUSTERS_DL_MR</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS_DL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}