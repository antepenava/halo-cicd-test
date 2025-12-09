create index halodb.idx_meddra_full_snomed_ct_fsn on
    halodb.meddra_full (
        snomed_ct_fsn
    );


-- sqlcl_snapshot {"hash":"909ee37ff1a2cdcfa131da1113b1bedf80509f1a","type":"INDEX","name":"IDX_MEDDRA_FULL_SNOMED_CT_FSN","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_SNOMED_CT_FSN</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SNOMED_CT_FSN</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}