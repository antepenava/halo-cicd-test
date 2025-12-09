create index halodb.idx_meddra_hlgt_hlt_comp_last_modified_date on
    halodb.meddra_hlgt_hlt_comp (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"3a3927133e75e45a671d53fc91a3da137208d9b9","type":"INDEX","name":"IDX_MEDDRA_HLGT_HLT_COMP_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_HLGT_HLT_COMP_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_HLGT_HLT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}