create index halodb.idx_gom_whodd_cluster_pairs_sim on
    halodb.gom_whodd_cluster_pairs (
        similarity,
        entity_id
    );


-- sqlcl_snapshot {"hash":"a370aeaa0a6e9860e6d603101cd9ead1d269d265","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_PAIRS_SIM","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_PAIRS_SIM</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_PAIRS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SIMILARITY</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}