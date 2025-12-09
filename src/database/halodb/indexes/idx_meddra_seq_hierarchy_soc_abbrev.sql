create index halodb.idx_meddra_seq_hierarchy_soc_abbrev on
    halodb.meddra_seq_hierarchy (
        soc_abbrev
    );


-- sqlcl_snapshot {"hash":"081d69a500ebc6fc9f2e499d94a6d48396d5ee91","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_SOC_ABBREV","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_SOC_ABBREV</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_ABBREV</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}