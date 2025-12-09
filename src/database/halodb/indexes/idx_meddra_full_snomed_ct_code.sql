create index halodb.idx_meddra_full_snomed_ct_code on
    halodb.meddra_full (
        snomed_ct_code
    );


-- sqlcl_snapshot {"hash":"bc8dc0c44fcdb47caad626924e6060646c4c39dc","type":"INDEX","name":"IDX_MEDDRA_FULL_SNOMED_CT_CODE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_SNOMED_CT_CODE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SNOMED_CT_CODE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}