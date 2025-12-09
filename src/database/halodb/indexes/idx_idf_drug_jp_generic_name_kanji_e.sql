create index halodb.idx_idf_drug_jp_generic_name_kanji_e on
    halodb.idf_drug_jp (
        generic_name_kanji,
        entity_id
    );


-- sqlcl_snapshot {"hash":"0c9cd69656438f59e9fa92f43f4ef372035be52d","type":"INDEX","name":"IDX_IDF_DRUG_JP_GENERIC_NAME_KANJI_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_GENERIC_NAME_KANJI_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANJI</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}