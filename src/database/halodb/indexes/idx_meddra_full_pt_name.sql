create index halodb.idx_meddra_full_pt_name on
    halodb.meddra_full (
        pt_name
    );


-- sqlcl_snapshot {"hash":"d4dd9d8afc77da3a4c3f68d451b6baeb0d39475d","type":"INDEX","name":"IDX_MEDDRA_FULL_PT_NAME","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_PT_NAME</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PT_NAME</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}