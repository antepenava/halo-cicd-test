create unique index halodb.idx_gom_meddra_cluster_members_term_collection on
    halodb.gom_meddra_cluster_members (
        entity_id,
        gom_meddra_cluster_id,
        term_collection_id,
        term_collection_revision
    );


-- sqlcl_snapshot {"hash":"c36dadb43bef21f6f11912425563fc620cf27a49","type":"INDEX","name":"IDX_GOM_MEDDRA_CLUSTER_MEMBERS_TERM_COLLECTION","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <UNIQUE></UNIQUE>\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_MEDDRA_CLUSTER_MEMBERS_TERM_COLLECTION</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_MEDDRA_CLUSTER_MEMBERS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>GOM_MEDDRA_CLUSTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TERM_COLLECTION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>TERM_COLLECTION_REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}