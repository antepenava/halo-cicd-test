create index halodb.idx_meddra_seq_hierarchy_pt_name_u on
    halodb.meddra_seq_hierarchy ( upper(pt_name) );


-- sqlcl_snapshot {"hash":"0f02f42d82343302264b860e21daf39562b71e9a","type":"INDEX","name":"IDX_MEDDRA_SEQ_HIERARCHY_PT_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SEQ_HIERARCHY_PT_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SEQ_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"PT_NAME\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}