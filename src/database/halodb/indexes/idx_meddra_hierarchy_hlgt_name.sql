create index halodb.idx_meddra_hierarchy_hlgt_name on
    halodb.meddra_hierarchy (
        hlgt_name
    );


-- sqlcl_snapshot {"hash":"591c02369830d8ac3e0113f4a4ddc710dae0bc59","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_HLGT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_HLGT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>HLGT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}