create index halodb.idx_idf_id_mapping_dddrcode_e on
    halodb.idf_id_mapping (
        dddrcode,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f59c689ab1e732c82e03540410bb924c72d74fbb","type":"INDEX","name":"IDX_IDF_ID_MAPPING_DDDRCODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_ID_MAPPING_DDDRCODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_ID_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DDDRCODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}