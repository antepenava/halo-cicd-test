create index halodb.idx_snomed_to_meddra_load_entity_id on
    halodb.snomed_to_meddra_load (
        entity_id
    );


-- sqlcl_snapshot {"hash":"6e97fa9a9c15abfa5f362f3202a7a753bed2063e","type":"INDEX","name":"IDX_SNOMED_TO_MEDDRA_LOAD_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_SNOMED_TO_MEDDRA_LOAD_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>SNOMED_TO_MEDDRA_LOAD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}