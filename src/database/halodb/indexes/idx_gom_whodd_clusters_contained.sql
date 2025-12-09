create index halodb.idx_gom_whodd_clusters_contained on
    halodb.gom_whodd_clusters (
        contained_clusters_ind
    );


-- sqlcl_snapshot {"hash":"f9ff242c1a3e651dc7dd3c427f7a54ebb6e5da77","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTERS_CONTAINED","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTERS_CONTAINED</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CONTAINED_CLUSTERS_IND</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}