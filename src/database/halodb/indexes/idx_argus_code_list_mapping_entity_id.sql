create index halodb.idx_argus_code_list_mapping_entity_id on
    halodb.argus_code_list_mapping (
        entity_id
    );


-- sqlcl_snapshot {"hash":"2daac735968ae04aa1d7345bdc8dd152e0aacbce","type":"INDEX","name":"IDX_ARGUS_CODE_LIST_MAPPING_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ARGUS_CODE_LIST_MAPPING_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>ARGUS_CODE_LIST_MAPPING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}