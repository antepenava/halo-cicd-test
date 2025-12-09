create index halodb.idx_gom_meddra_query_clusters_tmp on
    halodb.gom_meddra_query_clusters (
        temporary_ind,
        entity_id
    );


-- sqlcl_snapshot {"hash":"726ddc8ef9497372d88638a695fd4656271bdf2e","type":"INDEX","name":"IDX_GOM_MEDDRA_QUERY_CLUSTERS_TMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_QUERY_CLUSTERS_TMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_QUERY_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TEMPORARY_IND</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}