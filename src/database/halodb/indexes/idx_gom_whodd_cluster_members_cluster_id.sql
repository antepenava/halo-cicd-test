create index halodb.idx_gom_whodd_cluster_members_cluster_id on
    halodb.gom_whodd_cluster_members (
        gom_whodd_cluster_id
    );


-- sqlcl_snapshot {"hash":"8cf8af51eb4e4e081c65317d04e994a40d4418ce","type":"INDEX","name":"IDX_GOM_WHODD_CLUSTER_MEMBERS_CLUSTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_WHODD_CLUSTER_MEMBERS_CLUSTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_WHODD_CLUSTER_MEMBERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_WHODD_CLUSTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}