create index halodb.idx_gom_meddra_query_clusters_sim on
    halodb.gom_meddra_query_clusters (
        similarity,
        entity_id
    );


-- sqlcl_snapshot {"hash":"4f22b4986a25794a7317434677cac6cca5922fbf","type":"INDEX","name":"IDX_GOM_MEDDRA_QUERY_CLUSTERS_SIM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_QUERY_CLUSTERS_SIM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SIMILARITY</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}