create index halodb.idx_gom_whodd_cluster_pairs_tmp on
    halodb.gom_whodd_cluster_pairs (
        temporary_ind,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f28de64d14d5fa83e6440a002e5adfe59a83c2e1","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_PAIRS_TMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_PAIRS_TMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_PAIRS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>TEMPORARY_IND</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}