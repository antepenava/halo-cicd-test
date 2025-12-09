create index halodb.idx_idf_drug_comb_generic_name_kanji_e on
    halodb.idf_drug_combined (
        generic_name_kanji,
        entity_id
    );


-- sqlcl_snapshot {"hash":"36f28e768d78ca70a5d997423ad417ea8209c376","type":"INDEX","name":"IDX_IDF_DRUG_COMB_GENERIC_NAME_KANJI_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_COMB_GENERIC_NAME_KANJI_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_COMBINED</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GENERIC_NAME_KANJI</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}