create index halodb.idx_idf_drug_jp_generic_name_kana_e on
    halodb.idf_drug_jp (
        generic_name_kana,
        entity_id
    );


-- sqlcl_snapshot {"hash":"fbb67d03ec53a267c2b5597185b244eaaa766ca1","type":"INDEX","name":"IDX_IDF_DRUG_JP_GENERIC_NAME_KANA_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_GENERIC_NAME_KANA_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANA</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}