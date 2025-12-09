create index halodb.gom_meddra_query_clusters_idx1 on
    halodb.gom_meddra_query_clusters_old (
        master_id
    );


-- sqlcl_snapshot {"hash":"123ab9c062050a082fff11fd94f95400871bf534","type":"INDEX","name":"GOM_MEDDRA_QUERY_CLUSTERS_IDX1","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_MEDDRA_QUERY_CLUSTERS_IDX1</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS_OLD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}