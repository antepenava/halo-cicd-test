create index halodb.idx_meddra_full_primary_soc_flag on
    halodb.meddra_full (
        primary_soc_flag
    );


-- sqlcl_snapshot {"hash":"9ebb794c4f0d449a8e57c9e1caa94aed4cdf9cf5","type":"INDEX","name":"IDX_MEDDRA_FULL_PRIMARY_SOC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_PRIMARY_SOC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_SOC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}