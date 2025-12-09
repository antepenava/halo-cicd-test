create index halodb.idx_meddra_seq_hierarchy_primary_soc_flag on
    halodb.meddra_seq_hierarchy (
        primary_soc_flag
    );


-- sqlcl_snapshot {"hash":"2c306d6203d2efdb534e03f373a4fb5acc15bfd2","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_PRIMARY_SOC_FLAG","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_PRIMARY_SOC_FLAG</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRIMARY_SOC_FLAG</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}