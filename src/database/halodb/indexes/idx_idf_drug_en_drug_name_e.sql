create index halodb.idx_idf_drug_en_drug_name_e on
    halodb.idf_drug_en (
        drug_name,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c492ab4c40772b2b54f416e419f6ae4477dea7d5","type":"INDEX","name":"IDX_IDF_DRUG_EN_DRUG_NAME_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_EN_DRUG_NAME_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_EN</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_NAME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}