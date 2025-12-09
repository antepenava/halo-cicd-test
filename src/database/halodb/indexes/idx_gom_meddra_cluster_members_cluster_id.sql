create index halodb.idx_gom_meddra_cluster_members_cluster_id on
    halodb.gom_meddra_cluster_members (
        gom_meddra_cluster_id
    );


-- sqlcl_snapshot {"hash":"67379854722fddd99dfeec5499e0d04661c15f67","type":"INDEX","name":"IDX_GOM_MEDDRA_CLUSTER_MEMBERS_CLUSTER_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_CLUSTER_MEMBERS_CLUSTER_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_CLUSTER_MEMBERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GOM_MEDDRA_CLUSTER_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}