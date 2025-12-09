create index halodb.idx_idf_drug_jp_maintenance_flag_e on
    halodb.idf_drug_jp (
        maintenance_flag,
        entity_id
    );


-- sqlcl_snapshot {"hash":"4a0a4a347171c5a9cfce0e541e4fc658d8fc49f1","type":"INDEX","name":"IDX_IDF_DRUG_JP_MAINTENANCE_FLAG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_MAINTENANCE_FLAG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAINTENANCE_FLAG</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}