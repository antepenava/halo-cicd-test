create index halodb.idx_idf_id_mapping_lmd_e on
    halodb.idf_id_mapping (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"3ecdf6632209b8760587d6263b9a4ba8bb94ef16","type":"INDEX","name":"IDX_IDF_ID_MAPPING_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_ID_MAPPING_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}