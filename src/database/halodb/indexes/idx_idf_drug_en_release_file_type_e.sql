create index halodb.idx_idf_drug_en_release_file_type_e on
    halodb.idf_drug_en (
        release_file_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"d8c037c675216d7a1fb30795b7a53dcc7ebbf69c","type":"INDEX","name":"IDX_IDF_DRUG_EN_RELEASE_FILE_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_EN_RELEASE_FILE_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_EN</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RELEASE_FILE_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}