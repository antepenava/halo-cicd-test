create index halodb.idx_meddra_seq_hierarchy_pt_name on
    halodb.meddra_seq_hierarchy (
        pt_name
    );


-- sqlcl_snapshot {"hash":"2fc17a2c13f8cb058e762c971589697f4194684e","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_PT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_PT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}