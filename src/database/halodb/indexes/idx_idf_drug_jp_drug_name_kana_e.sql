create index halodb.idx_idf_drug_jp_drug_name_kana_e on
    halodb.idf_drug_jp (
        drug_name_kana,
        entity_id
    );


-- sqlcl_snapshot {"hash":"57ca5fe02d00ad9371c139ec239f9ca1bb88af2f","type":"INDEX","name":"IDX_IDF_DRUG_JP_DRUG_NAME_KANA_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_DRUG_NAME_KANA_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_NAME_KANA</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}