create index halodb.idx_meddra_seq_hierarchy_soc_code on
    halodb.meddra_seq_hierarchy (
        soc_code
    );


-- sqlcl_snapshot {"hash":"c8622029496e7f10b732a5f786d14eed7622d26e","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_SOC_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_SOC_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}