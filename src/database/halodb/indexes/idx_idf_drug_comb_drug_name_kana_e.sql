create index halodb.idx_idf_drug_comb_drug_name_kana_e on
    halodb.idf_drug_combined (
        drug_name_kana,
        entity_id
    );


-- sqlcl_snapshot {"hash":"a5d2945f19c3adf7c1fcb07e27b61dbb67308b56","type":"INDEX","name":"IDX_IDF_DRUG_COMB_DRUG_NAME_KANA_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_COMB_DRUG_NAME_KANA_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_NAME_KANA</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}