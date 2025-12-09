create index halodb.idx_idf_drug_comb_generic_name_kana_e on
    halodb.idf_drug_combined (
        generic_name_kana,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1b4ea2d9f3029ad2a0a2b8780a4d9ea4ab0e55e5","type":"INDEX","name":"IDX_IDF_DRUG_COMB_GENERIC_NAME_KANA_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_COMB_GENERIC_NAME_KANA_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANA</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}