create index halodb.idx_idf_drug_jp_release_ver_e on
    halodb.idf_drug_jp (
        release_version,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3888de288f07b3feb07bf9362fb9983d7b402788","type":"INDEX","name":"IDX_IDF_DRUG_JP_RELEASE_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_DRUG_JP_RELEASE_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_DRUG_JP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>RELEASE_VERSION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}