create index halodb.idx_idf_drug_jp_maintenance_seq_e on
    halodb.idf_drug_jp (
        maintenance_seq,
        entity_id
    );


-- sqlcl_snapshot {"hash":"cb1fb732667bc464c48e2108ea397f180d884f39","type":"INDEX","name":"IDX_IDF_DRUG_JP_MAINTENANCE_SEQ_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_MAINTENANCE_SEQ_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAINTENANCE_SEQ</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}