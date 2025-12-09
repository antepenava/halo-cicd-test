create index halodb.idx_gom_meddra_clusters_contained on
    halodb.gom_meddra_clusters (
        contained_clusters_ind
    );


-- sqlcl_snapshot {"hash":"befc8032ab2f541c119927087d00c5ea38f5a4dc","type":"INDEX","name":"IDX_GOM_MEDDRA_CLUSTERS_CONTAINED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_CLUSTERS_CONTAINED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CONTAINED_CLUSTERS_IND</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}