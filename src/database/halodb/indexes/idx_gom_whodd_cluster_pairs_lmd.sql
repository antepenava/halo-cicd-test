create index halodb.idx_gom_whodd_cluster_pairs_lmd on
    halodb.gom_whodd_cluster_pairs (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0f18989a25597fb61012d05cee0d1f637220bce3","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_PAIRS_LMD","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_PAIRS_LMD</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_PAIRS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}