create index halodb.idx_idap_master_extract_entity_id on
    halodb.idap_master_extract (
        entity_id
    );


-- sqlcl_snapshot {"hash":"7f0e6280d79aa5b68876530f3d481bf9a7b2350f","type":"INDEX","name":"IDX_IDAP_MASTER_EXTRACT_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDAP_MASTER_EXTRACT_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDAP_MASTER_EXTRACT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}