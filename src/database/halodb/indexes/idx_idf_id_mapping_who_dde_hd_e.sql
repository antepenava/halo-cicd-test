create index halodb.idx_idf_id_mapping_who_dde_hd_e on
    halodb.idf_id_mapping (
        who_dde_hd,
        entity_id
    );


-- sqlcl_snapshot {"hash":"d24aa8dea13a4848bea6faf2c9c420d94c425aa3","type":"INDEX","name":"IDX_IDF_ID_MAPPING_WHO_DDE_HD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_ID_MAPPING_WHO_DDE_HD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>WHO_DDE_HD</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}