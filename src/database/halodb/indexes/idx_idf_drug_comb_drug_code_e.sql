create index halodb.idx_idf_drug_comb_drug_code_e on
    halodb.idf_drug_combined (
        drug_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f8b1afadc66e26f492dac511df2bf5f50b808aab","type":"INDEX","name":"IDX_IDF_DRUG_COMB_DRUG_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_COMB_DRUG_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}