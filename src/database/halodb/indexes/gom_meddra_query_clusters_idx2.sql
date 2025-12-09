create index halodb.gom_meddra_query_clusters_idx2 on
    halodb.gom_meddra_query_clusters_old (
        linked_master_id
    );


-- sqlcl_snapshot {"hash":"6b659d4f50c581e6eda976111383afcfea3a029b","type":"INDEX","name":"GOM_MEDDRA_QUERY_CLUSTERS_IDX2","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_MEDDRA_QUERY_CLUSTERS_IDX2</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS_OLD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LINKED_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}