create index halodb.idx_idap_master_extract_detail_entity_id on
    halodb.idap_master_extract_detail (
        entity_id
    );


-- sqlcl_snapshot {"hash":"553d68268bcfd9c01aa277abc3f76d892bb7861a","type":"INDEX","name":"IDX_IDAP_MASTER_EXTRACT_DETAIL_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDAP_MASTER_EXTRACT_DETAIL_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDAP_MASTER_EXTRACT_DETAIL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}