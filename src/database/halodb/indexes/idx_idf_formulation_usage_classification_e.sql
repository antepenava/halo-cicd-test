create index halodb.idx_idf_formulation_usage_classification_e on
    halodb.idf_formulation (
        usage_classification,
        entity_id
    );


-- sqlcl_snapshot {"hash":"c0cfa3e0f658ad4cd3a008d3e697953801f077e6","type":"INDEX","name":"IDX_IDF_FORMULATION_USAGE_CLASSIFICATION_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_FORMULATION_USAGE_CLASSIFICATION_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_FORMULATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>USAGE_CLASSIFICATION</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}