create index halodb.idx_idf_drug_en_maintenance_seq_e on
    halodb.idf_drug_en (
        maintenance_seq,
        entity_id
    );


-- sqlcl_snapshot {"hash":"72684077384beb6a30d2b9bfcca03fcc184e7284","type":"INDEX","name":"IDX_IDF_DRUG_EN_MAINTENANCE_SEQ_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_EN_MAINTENANCE_SEQ_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_EN</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MAINTENANCE_SEQ</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}