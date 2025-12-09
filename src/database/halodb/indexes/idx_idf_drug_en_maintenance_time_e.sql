create index halodb.idx_idf_drug_en_maintenance_time_e on
    halodb.idf_drug_en (
        maintenance_time,
        entity_id
    );


-- sqlcl_snapshot {"hash":"9055c5532c09b8a7425d8915aa4e4ebfbeadb444","type":"INDEX","name":"IDX_IDF_DRUG_EN_MAINTENANCE_TIME_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_EN_MAINTENANCE_TIME_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_EN</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAINTENANCE_TIME</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}