create index halodb.idx_meddra_seq_hierarchy_soc_name on
    halodb.meddra_seq_hierarchy (
        soc_name
    );


-- sqlcl_snapshot {"hash":"01ac74aba7160c2b581da4000ef037fbab84f0ee","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_SOC_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_SOC_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}