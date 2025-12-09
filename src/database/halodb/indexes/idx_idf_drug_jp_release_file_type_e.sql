create index halodb.idx_idf_drug_jp_release_file_type_e on
    halodb.idf_drug_jp (
        release_file_type,
        entity_id
    );


-- sqlcl_snapshot {"hash":"08c5cb597972897287a0f19db78c3a4bb278f48b","type":"INDEX","name":"IDX_IDF_DRUG_JP_RELEASE_FILE_TYPE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_RELEASE_FILE_TYPE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RELEASE_FILE_TYPE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}