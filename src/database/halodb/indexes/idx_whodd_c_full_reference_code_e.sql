create index halodb.idx_whodd_c_full_reference_code_e on
    halodb.whodd_c_full (
        reference_code,
        whodd_c_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"e4ba8aa313fcf2eab221c002a1c687d783de7352","type":"INDEX","name":"IDX_WHODD_C_FULL_REFERENCE_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_FULL_REFERENCE_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>REFERENCE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_C_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}