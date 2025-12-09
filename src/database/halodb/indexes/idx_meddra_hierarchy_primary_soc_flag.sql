create index halodb.idx_meddra_hierarchy_primary_soc_flag on
    halodb.meddra_hierarchy (
        primary_soc_flag
    );


-- sqlcl_snapshot {"hash":"6cf27e124cf4c6d32832134a1b44590f2d96ff3a","type":"INDEX","name":"IDX_MEDDRA_HIERARCHY_PRIMARY_SOC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HIERARCHY_PRIMARY_SOC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_SOC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}