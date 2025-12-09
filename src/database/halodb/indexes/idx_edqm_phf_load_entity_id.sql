create index halodb.idx_edqm_phf_load_entity_id on
    halodb.edqm_phf_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"673431077ca2a06c8232a5579edd3d4b1eb6d05a","type":"INDEX","name":"IDX_EDQM_PHF_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_EDQM_PHF_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>EDQM_PHF_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}