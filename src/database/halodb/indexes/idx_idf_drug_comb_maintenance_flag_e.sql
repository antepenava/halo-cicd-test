create index halodb.idx_idf_drug_comb_maintenance_flag_e on
    halodb.idf_drug_combined (
        maintenance_flag,
        entity_id
    );


-- sqlcl_snapshot {"hash":"dde8e196f4be194e3df0564ad7dd4f5cd15d9375","type":"INDEX","name":"IDX_IDF_DRUG_COMB_MAINTENANCE_FLAG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_COMB_MAINTENANCE_FLAG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAINTENANCE_FLAG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}