create index halodb.idx_idf_drug_en_drug_code_e on
    halodb.idf_drug_en (
        drug_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c843ffe2e5175cd163c60c8a4beb59ca9debb247","type":"INDEX","name":"IDX_IDF_DRUG_EN_DRUG_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_EN_DRUG_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_EN</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}