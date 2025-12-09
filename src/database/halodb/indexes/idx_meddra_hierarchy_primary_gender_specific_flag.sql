create index halodb.idx_meddra_hierarchy_primary_gender_specific_flag on
    halodb.meddra_hierarchy (
        gender_specific_flag
    );


-- sqlcl_snapshot {"hash":"332a8205c76735ad4d48fd2df55bd82913b6c5d7","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_PRIMARY_GENDER_SPECIFIC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_PRIMARY_GENDER_SPECIFIC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENDER_SPECIFIC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}